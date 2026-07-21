import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/drift.dart';
import 'package:jodate/core/database/database.dart';
import 'package:jodate/core/services/notification_service.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

class BirthdayListNotifier extends StateNotifier<AsyncValue<List<Birthday>>> {
  final AppDatabase _db;
  final NotificationService _notificationService = NotificationService();

  BirthdayListNotifier(this._db) : super(const AsyncValue.loading()) {
    _loadBirthdays();
  }

  Future<void> _loadBirthdays() async {
    try {
      final query = _db.select(_db.birthdays);
      query.watch().listen((list) async {
        state = AsyncValue.data(list);
        
        // Reschedule notifications for all birthdays to keep them in sync, especially for Windows timers
        try {
          await Future.wait(list.map((b) => _notificationService.scheduleBirthdayNotifications(b)));
        } catch (e) {
          print('Warning: Failed to schedule some notifications on list update: $e');
        }
      }, onError: (err, stack) {
        state = AsyncValue.error(err, stack);
      });
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> addBirthday(BirthdaysCompanion companion) async {
    final id = await _db.into(_db.birthdays).insert(companion);
    final inserted = await (_db.select(_db.birthdays)..where((t) => t.id.equals(id))).getSingle();
    await _notificationService.scheduleBirthdayNotifications(inserted);
  }

  Future<void> updateBirthday(Birthday birthday) async {
    await _db.update(_db.birthdays).replace(birthday);
    await _notificationService.scheduleBirthdayNotifications(birthday);
  }

  Future<void> deleteBirthday(int id) async {
    await _notificationService.cancelBirthdayNotifications(id);
    await (_db.delete(_db.birthdays)..where((t) => t.id.equals(id))).go();
  }

  Future<void> toggleFavorite(Birthday birthday) async {
    final updated = birthday.copyWith(isFavorite: !birthday.isFavorite);
    await updateBirthday(updated);
  }
  
  Future<void> importCompanionList(List<BirthdaysCompanion> companions) async {
    await _db.batch((batch) {
      batch.insertAll(_db.birthdays, companions, mode: InsertMode.insertOrReplace);
    });
    
    final all = await _db.select(_db.birthdays).get();
    for (final b in all) {
      await _notificationService.scheduleBirthdayNotifications(b);
    }
  }
}

final birthdayListProvider = StateNotifierProvider<BirthdayListNotifier, AsyncValue<List<Birthday>>>((ref) {
  final db = ref.watch(databaseProvider);
  return BirthdayListNotifier(db);
});
