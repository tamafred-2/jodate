import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jodate/core/database/database.dart';
import 'birthday_provider.dart';

enum SortOption { upcoming, alphabetical }

class FilterState {
  final String searchQuery;
  final String selectedRelationship;
  final bool showOnlyFavorites;
  final SortOption sortOption;

  FilterState({
    this.searchQuery = '',
    this.selectedRelationship = 'All',
    this.showOnlyFavorites = false,
    this.sortOption = SortOption.upcoming,
  });

  FilterState copyWith({
    String? searchQuery,
    String? selectedRelationship,
    bool? showOnlyFavorites,
    SortOption? sortOption,
  }) {
    return FilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      selectedRelationship: selectedRelationship ?? this.selectedRelationship,
      showOnlyFavorites: showOnlyFavorites ?? this.showOnlyFavorites,
      sortOption: sortOption ?? this.sortOption,
    );
  }
}

class FilterNotifier extends StateNotifier<FilterState> {
  FilterNotifier() : super(FilterState());

  void setSearchQuery(String query) => state = state.copyWith(searchQuery: query);
  void setSelectedRelationship(String rel) => state = state.copyWith(selectedRelationship: rel);
  void toggleFavoritesOnly() => state = state.copyWith(showOnlyFavorites: !state.showOnlyFavorites);
  void setSortOption(SortOption option) => state = state.copyWith(sortOption: option);
}

final filterProvider = StateNotifierProvider<FilterNotifier, FilterState>((ref) {
  return FilterNotifier();
});

int daysUntilBirthday(DateTime birthDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  var nextBirthday = DateTime(now.year, birthDate.month, birthDate.day);
  if (nextBirthday.isBefore(today)) {
    nextBirthday = DateTime(now.year + 1, birthDate.month, birthDate.day);
  }
  return nextBirthday.difference(today).inDays;
}

int calculateAge(DateTime birthDate) {
  final now = DateTime.now();
  int age = now.year - birthDate.year;
  if (now.month < birthDate.month || (now.month == birthDate.month && now.day < birthDate.day)) {
    age--;
  }
  return age;
}

int calculateTurningAge(DateTime birthDate) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  var nextBirthday = DateTime(now.year, birthDate.month, birthDate.day);
  if (nextBirthday.isBefore(today)) {
    nextBirthday = DateTime(now.year + 1, birthDate.month, birthDate.day);
  }
  return nextBirthday.year - birthDate.year;
}

final filteredBirthdaysProvider = Provider<AsyncValue<List<Birthday>>>((ref) {
  final birthdaysAsync = ref.watch(birthdayListProvider);
  final filter = ref.watch(filterProvider);

  return birthdaysAsync.when(
    data: (birthdays) {
      var list = List<Birthday>.from(birthdays);

      if (filter.searchQuery.isNotEmpty) {
        final query = filter.searchQuery.toLowerCase();
        list = list.where((b) => b.name.toLowerCase().contains(query) || (b.notes?.toLowerCase().contains(query) ?? false)).toList();
      }

      if (filter.selectedRelationship != 'All') {
        list = list.where((b) => b.relationship == filter.selectedRelationship).toList();
      }

      if (filter.showOnlyFavorites) {
        list = list.where((b) => b.isFavorite).toList();
      }

      if (filter.sortOption == SortOption.upcoming) {
        list.sort((a, b) {
          final daysA = daysUntilBirthday(a.birthDate);
          final daysB = daysUntilBirthday(b.birthDate);
          return daysA.compareTo(daysB);
        });
      } else {
        list.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      }

      return AsyncValue.data(list);
    },
    loading: () => const AsyncValue.loading(),
    error: (err, stack) => AsyncValue.error(err, stack),
  );
});
