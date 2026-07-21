import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart' as d;
import 'package:intl/intl.dart';
import 'package:jodate/core/database/database.dart';
import 'package:jodate/features/birthdays/providers/birthday_provider.dart';

class BirthdayFormScreen extends ConsumerStatefulWidget {
  final Birthday? birthday;

  const BirthdayFormScreen({super.key, this.birthday});

  @override
  ConsumerState<BirthdayFormScreen> createState() => _BirthdayFormScreenState();
}

class _BirthdayFormScreenState extends ConsumerState<BirthdayFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _notesController;
  
  DateTime? _selectedDate;
  String _selectedRelationship = 'Friend';
  bool _isFavorite = false;

  bool _remindOnDay = true;
  bool _remindOneDayBefore = false;
  bool _remindSevenDaysBefore = false;
  TimeOfDay _reminderTime = const TimeOfDay(hour: 9, minute: 0);

  final List<String> _relationships = ['Family', 'Friend', 'Colleague', 'Other'];

  @override
  void initState() {
    super.initState();
    final b = widget.birthday;
    _nameController = TextEditingController(text: b?.name ?? '');
    _notesController = TextEditingController(text: b?.notes ?? '');
    
    if (b != null) {
      _selectedDate = b.birthDate;
      _selectedRelationship = b.relationship ?? 'Friend';
      _isFavorite = b.isFavorite;
      _remindOnDay = b.remindOnDay;
      _remindOneDayBefore = b.remindOneDayBefore;
      _remindSevenDaysBefore = b.remindSevenDaysBefore;
      _reminderTime = TimeOfDay(hour: b.reminderHour, minute: b.reminderMinute);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _reminderTime,
    );
    if (picked != null) {
      setState(() {
        _reminderTime = picked;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _selectedDate == null) {
      if (_selectedDate == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select a birth date.')),
        );
      }
      return;
    }

    final companion = BirthdaysCompanion(
      name: d.Value(_nameController.text.trim()),
      birthDate: d.Value(_selectedDate!),
      isFavorite: d.Value(_isFavorite),
      notes: d.Value(_notesController.text.trim().isEmpty ? null : _notesController.text.trim()),
      relationship: d.Value(_selectedRelationship),
      remindOnDay: d.Value(_remindOnDay),
      remindOneDayBefore: d.Value(_remindOneDayBefore),
      remindSevenDaysBefore: d.Value(_remindSevenDaysBefore),
      reminderHour: d.Value(_reminderTime.hour),
      reminderMinute: d.Value(_reminderTime.minute),
    );

    try {
      if (widget.birthday == null) {
        await ref.read(birthdayListProvider.notifier).addBirthday(companion);
      } else {
        final updated = widget.birthday!.copyWith(
          name: _nameController.text.trim(),
          birthDate: _selectedDate!,
          isFavorite: _isFavorite,
          notes: d.Value(_notesController.text.trim().isEmpty ? null : _notesController.text.trim()),
          relationship: d.Value(_selectedRelationship),
          remindOnDay: _remindOnDay,
          remindOneDayBefore: _remindOneDayBefore,
          remindSevenDaysBefore: _remindSevenDaysBefore,
          reminderHour: _reminderTime.hour,
          reminderMinute: _reminderTime.minute,
        );
        await ref.read(birthdayListProvider.notifier).updateBirthday(updated);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save birthday: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEditing = widget.birthday != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Birthday' : 'Add Birthday'),
        actions: [
          IconButton(
            onPressed: _save,
            icon: const Icon(Icons.check),
            tooltip: 'Save',
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (val) =>
                  val == null || val.trim().isEmpty ? 'Enter a name' : null,
            ),
            const SizedBox(height: 16),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: theme.colorScheme.outline),
              ),
              leading: const Icon(Icons.calendar_today),
              title: const Text('Birth Date *'),
              subtitle: Text(
                _selectedDate == null
                    ? 'Tap to select'
                    : DateFormat('MMMM d, yyyy').format(_selectedDate!),
              ),
              onTap: _selectDate,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: _selectedRelationship,
              decoration: const InputDecoration(
                labelText: 'Relationship',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.people),
              ),
              items: _relationships.map((r) => DropdownMenuItem(
                    value: r,
                    child: Text(r),
                  )).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _selectedRelationship = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes & Gift Ideas',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.edit_note),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
              title: const Text('Mark as Favorite'),
              subtitle: const Text('Show at the top of upcoming list'),
              value: _isFavorite,
              onChanged: (val) => setState(() => _isFavorite = val),
              secondary: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? Colors.red : null,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Notification Preferences',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 12),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Column(
                  children: [
                    CheckboxListTile(
                      title: const Text('Remind on the birthday'),
                      value: _remindOnDay,
                      onChanged: (val) => setState(() => _remindOnDay = val ?? false),
                    ),
                    CheckboxListTile(
                      title: const Text('Remind 1 day before'),
                      value: _remindOneDayBefore,
                      onChanged: (val) => setState(() => _remindOneDayBefore = val ?? false),
                    ),
                    CheckboxListTile(
                      title: const Text('Remind 7 days before'),
                      value: _remindSevenDaysBefore,
                      onChanged: (val) => setState(() => _remindSevenDaysBefore = val ?? false),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.access_time),
                      title: const Text('Reminder Time'),
                      subtitle: Text(_reminderTime.format(context)),
                      trailing: const Icon(Icons.arrow_drop_down),
                      onTap: _selectTime,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
