import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:jodate/core/services/backup_service.dart';
import 'package:jodate/core/services/update_service.dart';
import 'package:jodate/features/birthdays/providers/birthday_provider.dart';

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});

  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool _isLoading = false;

  Future<void> _exportBackup(bool isJson) async {
    setState(() => _isLoading = true);
    try {
      final birthdaysState = ref.read(birthdayListProvider);
      final birthdays = birthdaysState.value ?? [];

      if (birthdays.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No birthdays to export.')),
        );
        return;
      }

      final content = isJson 
          ? BackupService.exportToJson(birthdays)
          : BackupService.exportToCsv(birthdays);
      
      final fileName = isJson ? 'jodate_backup.json' : 'jodate_backup.csv';

      final tempDir = await getTemporaryDirectory();
      final tempFile = File('${tempDir.path}/$fileName');
      await tempFile.writeAsString(content);

      await Share.shareXFiles(
        [XFile(tempFile.path)],
        text: 'My Jodate Birthdays Backup (${isJson ? 'JSON' : 'CSV'})',
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Export failed: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _importBackup(bool isJson) async {
    setState(() => _isLoading = true);
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.any,
      );

      if (result == null) return;

      String? content;
      final file = result.files.single;
      if (file.path != null) {
        content = await File(file.path!).readAsString();
      } else if (file.bytes != null) {
        content = utf8.decode(file.bytes!);
      }

      if (content == null || content.trim().isEmpty) {
        throw Exception('Selected file is empty.');
      }

      final companions = isJson 
          ? BackupService.importFromJson(content)
          : BackupService.importFromCsv(content);

      if (companions.isEmpty) {
        throw Exception('No valid records found in the backup file.');
      }

      // Show confirmation dialog before overwriting / importing
      if (!mounted) return;
      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Import Backup'),
          content: Text('Importing will add or replace ${companions.length} birthdays in your local database. Do you want to proceed?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Import'),
            ),
          ],
        ),
      );

      if (confirm != true) return;

      await ref.read(birthdayListProvider.notifier).importCompanionList(companions);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Successfully imported ${companions.length} birthdays!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Import failed: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _checkUpdates() async {
    setState(() => _isLoading = true);
    try {
      final release = await UpdateService.checkLatestRelease();
      if (!mounted) return;
      if (release != null) {
        final String newVersion = release['tag_name'] as String? ?? 'New Version';
        final String body = release['body'] as String? ?? 'No release notes provided.';

        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Update Available: $newVersion'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('A new update is available. Here is what is new:'),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      body,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Later'),
              ),
              FilledButton(
                onPressed: () async {
                  Navigator.pop(context);
                  await UpdateService.launchDownloadUrl(release);
                },
                child: const Text('Download Update'),
              ),
            ],
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('You are already on the latest version!')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to check for updates: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Backup & Restore'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                Card(
                  elevation: 0,
                  color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.shield_outlined, color: theme.colorScheme.primary, size: 28),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Offline-First & Private',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your birthday data is stored locally and securely on your device. Use the options below to export backups in standard open formats, or restore your database from a previous backup file.',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'JSON Backups (Recommended)',
                  style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.download),
                        title: const Text('Export JSON Backup'),
                        subtitle: const Text('Save your birthdays into a portable JSON file.'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _exportBackup(true),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.upload),
                        title: const Text('Import JSON Backup'),
                        subtitle: const Text('Restore database from a Jodate JSON file.'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _importBackup(true),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'CSV Backups',
                  style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.download),
                        title: const Text('Export CSV Spreadsheet'),
                        subtitle: const Text('Save your birthdays as a CSV file to open in Excel/Sheets.'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _exportBackup(false),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.upload),
                        title: const Text('Import CSV Spreadsheet'),
                        subtitle: const Text('Load birthdays from a CSV spreadsheet.'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _importBackup(false),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'App Updates',
                  style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.system_update_alt),
                    title: const Text('Check for Updates'),
                    subtitle: const Text('Current Version: ${UpdateService.currentVersion}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: _checkUpdates,
                  ),
                ),
              ],
            ),
    );
  }
}
