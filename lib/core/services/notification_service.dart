import 'dart:async';
import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:jodate/core/database/database.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  final Map<int, Timer> _activeTimers = {};
  final _notificationStreamController = StreamController<BirthdayNotificationEvent>.broadcast();
  Stream<BirthdayNotificationEvent> get notificationStream => _notificationStreamController.stream;

  Future<void> init() async {
    try {
      tz.initializeTimeZones();
      final String timeZoneName = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timeZoneName));
    } catch (e) {
      print('Warning: Failed to initialize local timezone: $e. Falling back to UTC.');
      try {
        tz.setLocalLocation(tz.getLocation('UTC'));
      } catch (err) {
        print('Error: Failed to set local location to UTC: $err');
      }
    }

    try {
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      const DarwinInitializationSettings initializationSettingsDarwin =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const InitializationSettings initializationSettings = InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsDarwin,
      );

      if (!Platform.isWindows) {
        await _notificationsPlugin.initialize(
          initializationSettings,
          onDidReceiveNotificationResponse: (details) {
            // Handle notification click if needed
          },
        );
      }
    } catch (e) {
      print('Warning: Failed to initialize local notifications plugin: $e');
    }
  }

  Future<void> scheduleBirthdayNotifications(Birthday birthday) async {
    try {
      await cancelBirthdayNotifications(birthday.id);

      final month = birthday.birthDate.month;
      final day = birthday.birthDate.day;
      final hour = birthday.reminderHour;
      final minute = birthday.reminderMinute;

      if (Platform.isWindows) {
        if (birthday.remindOnDay) {
          final scheduledDate = _nextInstanceOfDateLocal(month, day, hour, minute);
          _scheduleWindowsTimer(
            id: birthday.id * 10,
            title: "🎂 It's ${birthday.name}'s Birthday!",
            body: birthday.notes != null && birthday.notes!.isNotEmpty
                ? "Wish them a happy birthday! Notes: ${birthday.notes}"
                : "Wish them a happy birthday today!",
            scheduledDate: scheduledDate,
            name: birthday.name,
            note: birthday.notes,
          );
        }

        if (birthday.remindOneDayBefore) {
          final tempDate = DateTime(DateTime.now().year, month, day).subtract(const Duration(days: 1));
          final scheduledDate = _nextInstanceOfDateLocal(tempDate.month, tempDate.day, hour, minute);
          _scheduleWindowsTimer(
            id: birthday.id * 10 + 1,
            title: "🎉 ${birthday.name}'s Birthday is Tomorrow!",
            body: "Don't forget to prepare a wish or gift for tomorrow!",
            scheduledDate: scheduledDate,
            name: birthday.name,
            note: null,
          );
        }

        if (birthday.remindSevenDaysBefore) {
          final tempDate = DateTime(DateTime.now().year, month, day).subtract(const Duration(days: 7));
          final scheduledDate = _nextInstanceOfDateLocal(tempDate.month, tempDate.day, hour, minute);
          _scheduleWindowsTimer(
            id: birthday.id * 10 + 2,
            title: "📅 ${birthday.name}'s Birthday is in a Week!",
            body: "Get ready to celebrate their special day on ${month}/${day}!",
            scheduledDate: scheduledDate,
            name: birthday.name,
            note: null,
          );
        }
        return;
      }

      final now = tz.TZDateTime.now(tz.local);
      if (birthday.remindOnDay) {
        final scheduledDate = _nextInstanceOfDate(month, day, hour, minute);
        await _scheduleNotification(
          id: birthday.id * 10,
          title: "🎂 It's ${birthday.name}'s Birthday!",
          body: birthday.notes != null && birthday.notes!.isNotEmpty
              ? "Wish them a happy birthday! Notes: ${birthday.notes}"
              : "Wish them a happy birthday today!",
          scheduledDate: scheduledDate,
        );
      }

      if (birthday.remindOneDayBefore) {
        final tempDate = DateTime(now.year, month, day).subtract(const Duration(days: 1));
        final scheduledDate = _nextInstanceOfDate(tempDate.month, tempDate.day, hour, minute);
        await _scheduleNotification(
          id: birthday.id * 10 + 1,
          title: "🎉 ${birthday.name}'s Birthday is Tomorrow!",
          body: "Don't forget to prepare a wish or gift for tomorrow!",
          scheduledDate: scheduledDate,
        );
      }

      if (birthday.remindSevenDaysBefore) {
        final tempDate = DateTime(now.year, month, day).subtract(const Duration(days: 7));
        final scheduledDate = _nextInstanceOfDate(tempDate.month, tempDate.day, hour, minute);
        await _scheduleNotification(
          id: birthday.id * 10 + 2,
          title: "📅 ${birthday.name}'s Birthday is in a Week!",
          body: "Get ready to celebrate their special day on ${month}/${day}!",
          scheduledDate: scheduledDate,
        );
      }
    } catch (e) {
      print('Warning: Failed to schedule notifications: $e');
    }
  }

  Future<void> cancelBirthdayNotifications(int birthdayId) async {
    try {
      if (Platform.isWindows) {
        _activeTimers[birthdayId * 10]?.cancel();
        _activeTimers.remove(birthdayId * 10);
        _activeTimers[birthdayId * 10 + 1]?.cancel();
        _activeTimers.remove(birthdayId * 10 + 1);
        _activeTimers[birthdayId * 10 + 2]?.cancel();
        _activeTimers.remove(birthdayId * 10 + 2);
      }
      if (!Platform.isWindows) {
        await _notificationsPlugin.cancel(birthdayId * 10);
        await _notificationsPlugin.cancel(birthdayId * 10 + 1);
        await _notificationsPlugin.cancel(birthdayId * 10 + 2);
      }
    } catch (e) {
      print('Warning: Failed to cancel notifications: $e');
    }
  }

  Future<void> _scheduleNotification({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
  }) async {
    try {
      const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
        'birthday_reminders',
        'Birthday Reminders',
        channelDescription: 'Notifications for upcoming birthdays',
        importance: Importance.max,
        priority: Priority.high,
      );

      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

      const NotificationDetails platformDetails = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _notificationsPlugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        platformDetails,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dateAndTime,
      );
    } catch (e) {
      print('Warning: Failed to schedule zoned notification (id $id): $e');
    }
  }
  void _scheduleWindowsTimer({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    required String name,
    required String? note,
  }) {
    _activeTimers[id]?.cancel();
    final now = DateTime.now();
    final difference = scheduledDate.difference(now);
    
    print('-----------------------------------------');
    print('[NOTIFICATION] Scheduling Windows Timer:');
    print('  - ID: $id');
    print('  - Target Date: $scheduledDate');
    print('  - Current Time: $now');
    print('  - Difference: ${difference.inSeconds} seconds (${difference.inMinutes} minutes)');
    print('-----------------------------------------');

    if (difference.isNegative) {
      print('[NOTIFICATION] Target time is in the past! Not scheduling.');
      return;
    }

    _activeTimers[id] = Timer(difference, () async {
      print('[NOTIFICATION] Timer fired for ID $id! Sending Windows Toast...');
      _notificationStreamController.add(BirthdayNotificationEvent(name: name, note: note));
      await _showWindowsNotification(title, body);
      _activeTimers.remove(id);
    });
  }

  DateTime _nextInstanceOfDateLocal(int month, int day, int hour, int minute) {
    final now = DateTime.now();
    int targetYear = now.year;
    var scheduledDate = DateTime(targetYear, month, day, hour, minute);
    if (scheduledDate.isBefore(now)) {
      scheduledDate = DateTime(targetYear + 1, month, day, hour, minute);
    }
    return scheduledDate;
  }
  Future<void> _showWindowsNotification(String title, String body) async {
    print('[NOTIFICATION] Invoking powershell toast notification script...');
    final powershellScript = '''
[void] [Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime]
[void] [Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom, ContentType = WindowsRuntime]

\$xml = "<toast><visual><binding template='ToastGeneric'><text>${title.replaceAll('"', '\\"')}</text><text>${body.replaceAll('"', '\\"')}</text></binding></visual></toast>"
\$doc = New-Object Windows.Data.Xml.Dom.XmlDocument
\$doc.LoadXml(\$xml)
\$toast = New-Object Windows.UI.Notifications.ToastNotification(\$doc)
[Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier('PowerShell').Show(\$toast)
Start-Sleep -Seconds 2
''';
    try {
      final result = await Process.run('powershell', ['-Command', powershellScript]);
      print('[NOTIFICATION] PowerShell process complete:');
      print('  - Exit Code: ${result.exitCode}');
      if (result.stdout.toString().trim().isNotEmpty) print('  - Stdout: ${result.stdout}');
      if (result.stderr.toString().trim().isNotEmpty) print('  - Stderr: ${result.stderr}');
    } catch (e) {
      print('[NOTIFICATION] Warning: Failed to show Windows notification: $e');
    }
  }

  tz.TZDateTime _nextInstanceOfDate(int month, int day, int hour, int minute) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    int targetYear = now.year;
    tz.TZDateTime scheduledDate =
        tz.TZDateTime(tz.local, targetYear, month, day, hour, minute);
    if (scheduledDate.isBefore(now)) {
      scheduledDate =
          tz.TZDateTime(tz.local, targetYear + 1, month, day, hour, minute);
    }
    return scheduledDate;
  }
}

class BirthdayNotificationEvent {
  final String name;
  final String? note;

  BirthdayNotificationEvent({
    required this.name,
    this.note,
  });
}
