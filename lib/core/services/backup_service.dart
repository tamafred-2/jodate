import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:jodate/core/database/database.dart';

class BackupService {
  static String exportToJson(List<Birthday> birthdays) {
    final List<Map<String, dynamic>> list = birthdays.map((b) => {
      'name': b.name,
      'birthDate': b.birthDate.toIso8601String(),
      'isFavorite': b.isFavorite,
      'notes': b.notes,
      'relationship': b.relationship,
      'remindOnDay': b.remindOnDay,
      'remindOneDayBefore': b.remindOneDayBefore,
      'remindSevenDaysBefore': b.remindSevenDaysBefore,
      'reminderHour': b.reminderHour,
      'reminderMinute': b.reminderMinute,
    }).toList();
    return const JsonEncoder.withIndent('  ').convert(list);
  }

  static List<BirthdaysCompanion> importFromJson(String jsonString) {
    final List<dynamic> list = json.decode(jsonString);
    return list.map((item) {
      final map = item as Map<String, dynamic>;
      return BirthdaysCompanion.insert(
        name: map['name'] as String,
        birthDate: DateTime.parse(map['birthDate'] as String),
        isFavorite: Value(map['isFavorite'] as bool? ?? false),
        notes: Value(map['notes'] as String?),
        relationship: Value(map['relationship'] as String?),
        remindOnDay: Value(map['remindOnDay'] as bool? ?? true),
        remindOneDayBefore: Value(map['remindOneDayBefore'] as bool? ?? false),
        remindSevenDaysBefore: Value(map['remindSevenDaysBefore'] as bool? ?? false),
        reminderHour: Value(map['reminderHour'] as int? ?? 9),
        reminderMinute: Value(map['reminderMinute'] as int? ?? 0),
      );
    }).toList();
  }

  static String exportToCsv(List<Birthday> birthdays) {
    final buffer = StringBuffer();
    buffer.writeln('name,birthDate,isFavorite,notes,relationship,remindOnDay,remindOneDayBefore,remindSevenDaysBefore,reminderHour,reminderMinute');
    for (final b in birthdays) {
      final values = [
        _escapeCsvValue(b.name),
        b.birthDate.toIso8601String(),
        b.isFavorite.toString(),
        _escapeCsvValue(b.notes),
        _escapeCsvValue(b.relationship),
        b.remindOnDay.toString(),
        b.remindOneDayBefore.toString(),
        b.remindSevenDaysBefore.toString(),
        b.reminderHour.toString(),
        b.reminderMinute.toString(),
      ];
      buffer.writeln(values.join(','));
    }
    return buffer.toString();
  }

  static List<BirthdaysCompanion> importFromCsv(String csvString) {
    final lines = csvString.split(RegExp(r'\r?\n'));
    if (lines.isEmpty) return [];

    final List<BirthdaysCompanion> result = [];
    
    for (int i = 1; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.isEmpty) continue;
      
      final parts = _parseCsvLine(line);
      if (parts.length < 10) continue;
      
      final name = parts[0];
      final birthDate = DateTime.parse(parts[1]);
      final isFavorite = parts[2].toLowerCase() == 'true';
      final notes = parts[3].isEmpty ? null : parts[3];
      final relationship = parts[4].isEmpty ? null : parts[4];
      final remindOnDay = parts[5].toLowerCase() == 'true';
      final remindOneDayBefore = parts[6].toLowerCase() == 'true';
      final remindSevenDaysBefore = parts[7].toLowerCase() == 'true';
      final reminderHour = int.tryParse(parts[8]) ?? 9;
      final reminderMinute = int.tryParse(parts[9]) ?? 0;

      result.add(BirthdaysCompanion.insert(
        name: name,
        birthDate: birthDate,
        isFavorite: Value(isFavorite),
        notes: Value(notes),
        relationship: Value(relationship),
        remindOnDay: Value(remindOnDay),
        remindOneDayBefore: Value(remindOneDayBefore),
        remindSevenDaysBefore: Value(remindSevenDaysBefore),
        reminderHour: Value(reminderHour),
        reminderMinute: Value(reminderMinute),
      ));
    }
    return result;
  }

  static String _escapeCsvValue(String? value) {
    if (value == null) return '';
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  static List<String> _parseCsvLine(String line) {
    final List<String> result = [];
    final current = StringBuffer();
    bool inQuotes = false;
    for (int i = 0; i < line.length; i++) {
      final char = line[i];
      if (char == '"') {
        if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
          current.write('"');
          i++;
        } else {
          inQuotes = !inQuotes;
        }
      } else if (char == ',' && !inQuotes) {
        result.add(current.toString());
        current.clear();
      } else {
        current.write(char);
      }
    }
    result.add(current.toString());
    return result;
  }
}
