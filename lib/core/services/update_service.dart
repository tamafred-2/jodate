import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateService {
  static const String currentVersion = '1.0.0';
  static const String repoOwner = 'tamafred-2';
  static const String repoName = 'jodate';

  static Future<Map<String, dynamic>?> checkLatestRelease() async {
    final client = HttpClient();
    try {
      final request = await client.getUrl(
        Uri.parse('https://api.github.com/repos/$repoOwner/$repoName/releases/latest'),
      );
      request.headers.set('User-Agent', 'Jodate-App');
      final response = await request.close();
      
      if (response.statusCode == 200) {
        final responseBody = await response.transform(utf8.decoder).join();
        final data = json.decode(responseBody) as Map<String, dynamic>;
        
        final latestTag = data['tag_name'] as String? ?? '';
        final cleanLatest = latestTag.replaceAll(RegExp(r'[vV]'), '').trim();
        
        if (_isVersionNewer(currentVersion, cleanLatest)) {
          return data;
        }
      }
    } catch (e) {
      debugPrint('Error checking updates: $e');
    } finally {
      client.close();
    }
    return null;
  }

  static bool _isVersionNewer(String current, String latest) {
    try {
      final currentParts = current.split('.').map(int.parse).toList();
      final latestParts = latest.split('.').map(int.parse).toList();
      
      for (var i = 0; i < latestParts.length; i++) {
        if (i >= currentParts.length) {
          return true; // e.g. 1.0.0 vs 1.0.0.1
        }
        if (latestParts[i] > currentParts[i]) {
          return true;
        } else if (latestParts[i] < currentParts[i]) {
          return false;
        }
      }
    } catch (e) {
      // If version format is not standard, fallback to simple string comparison
      return current != latest;
    }
    return false;
  }

  static Future<void> launchDownloadUrl(Map<String, dynamic> releaseData) async {
    String? downloadUrl;
    final assets = releaseData['assets'] as List<dynamic>? ?? [];
    
    if (Platform.isAndroid) {
      // Find asset containing .apk
      final apkAsset = assets.firstWhere(
        (asset) => (asset['name'] as String).toLowerCase().endsWith('.apk'),
        orElse: () => null,
      );
      if (apkAsset != null) {
        downloadUrl = apkAsset['browser_download_url'] as String?;
      }
    } else if (Platform.isWindows) {
      // Find asset containing .zip
      final zipAsset = assets.firstWhere(
        (asset) => (asset['name'] as String).toLowerCase().endsWith('.zip'),
        orElse: () => null,
      );
      if (zipAsset != null) {
        downloadUrl = zipAsset['browser_download_url'] as String?;
      }
    }
    
    // Fallback to release HTML page url if no specific asset found
    downloadUrl ??= releaseData['html_url'] as String?;
    
    if (downloadUrl != null) {
      final uri = Uri.parse(downloadUrl);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }
}
