import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:jodate/features/birthdays/providers/birthday_provider.dart';
import 'package:jodate/features/birthdays/providers/filter_provider.dart';
import 'package:jodate/core/utils/zodiac.dart';
import 'package:jodate/features/birthdays/screens/birthday_form_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  Widget _buildRelationshipChips(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(filterProvider);
    final relationships = ['All', 'Family', 'Friend', 'Colleague', 'Other'];

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: relationships.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final rel = relationships[index];
          final isSelected = filter.selectedRelationship == rel;

          return ChoiceChip(
            label: Text(rel),
            selected: isSelected,
            onSelected: (selected) {
              if (selected) {
                ref.read(filterProvider.notifier).setSelectedRelationship(rel);
              }
            },
          );
        },
      ),
    );
  }

  Widget _buildSortAndFilterRow(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(filterProvider);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              FilterChip(
                label: const Text('Favorites Only'),
                selected: filter.showOnlyFavorites,
                avatar: Icon(
                  filter.showOnlyFavorites ? Icons.favorite : Icons.favorite_border,
                  size: 16,
                  color: filter.showOnlyFavorites ? Colors.red : null,
                ),
                onSelected: (val) {
                  ref.read(filterProvider.notifier).toggleFavoritesOnly();
                },
              ),
            ],
          ),
          DropdownButton<SortOption>(
            value: filter.sortOption,
            underline: const SizedBox(),
            icon: Icon(Icons.sort, color: theme.colorScheme.primary),
            items: const [
              DropdownMenuItem(
                value: SortOption.upcoming,
                child: Text('Sort by Upcoming'),
              ),
              DropdownMenuItem(
                value: SortOption.alphabetical,
                child: Text('Sort Alphabetically'),
              ),
            ],
            onChanged: (val) {
              if (val != null) {
                ref.read(filterProvider.notifier).setSortOption(val);
              }
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final birthdaysState = ref.watch(filteredBirthdaysProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Jodate'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SearchBar(
              hintText: 'Search birthdays by name...',
              leading: const Icon(Icons.search),
              onChanged: (val) {
                ref.read(filterProvider.notifier).setSearchQuery(val);
              },
            ),
          ),
          _buildRelationshipChips(context, ref),
          _buildSortAndFilterRow(context, ref),
          const Divider(height: 1),
          Expanded(
            child: birthdaysState.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text('Error loading birthdays: $err')),
              data: (birthdays) {
                if (birthdays.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cake_outlined,
                          size: 64,
                          color: theme.colorScheme.onSurfaceVariant.withOpacity(0.5),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No birthdays found',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap + to add your first birthday.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(16.0),
                  itemCount: birthdays.length,
                  itemBuilder: (context, index) {
                    final birthday = birthdays[index];
                    final daysLeft = daysUntilBirthday(birthday.birthDate);
                    final turningAge = calculateTurningAge(birthday.birthDate);
                    final zodiac = getZodiacSign(birthday.birthDate);

                    Widget countdownWidget;
                    if (daysLeft == 0) {
                      countdownWidget = Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.errorContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          '🎉 Today!',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onErrorContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    } else if (daysLeft == 1) {
                      countdownWidget = Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          'Tomorrow',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      );
                    } else {
                      countdownWidget = Text(
                        'In $daysLeft days',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      );
                    }

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      elevation: daysLeft == 0 ? 2 : 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: daysLeft == 0 
                              ? theme.colorScheme.error 
                              : theme.colorScheme.outlineVariant,
                        ),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: daysLeft == 0 
                              ? theme.colorScheme.errorContainer 
                              : theme.colorScheme.primaryContainer,
                          child: Text(
                            birthday.name.substring(0, 1).toUpperCase(),
                            style: TextStyle(
                              color: daysLeft == 0 
                                  ? theme.colorScheme.onErrorContainer 
                                  : theme.colorScheme.onPrimaryContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                birthday.name,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            IconButton(
                              icon: Icon(
                                birthday.isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: birthday.isFavorite ? Colors.red : null,
                                size: 20,
                              ),
                              onPressed: () {
                                ref.read(birthdayListProvider.notifier).toggleFavorite(birthday);
                              },
                            ),
                          ],
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${DateFormat('MMM d, yyyy').format(birthday.birthDate)} (Turning $turningAge) • $zodiac',
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                if (birthday.relationship != null) ...[
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.secondaryContainer,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      birthday.relationship!,
                                      style: TextStyle(
                                        fontSize: 10,
                                        color: theme.colorScheme.onSecondaryContainer,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                if (birthday.notes != null && birthday.notes!.isNotEmpty)
                                  Expanded(
                                    child: Text(
                                      birthday.notes!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: theme.textTheme.bodySmall?.copyWith(
                                        color: theme.colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            countdownWidget,
                            PopupMenuButton<String>(
                              icon: const Icon(Icons.more_vert),
                              onSelected: (value) async {
                                if (value == 'edit') {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BirthdayFormScreen(birthday: birthday),
                                    ),
                                  );
                                } else if (value == 'delete') {
                                  final confirm = await showDialog<bool>(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text('Delete Birthday'),
                                      content: Text('Are you sure you want to delete ${birthday.name}\'s birthday?'),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, false),
                                          child: const Text('Cancel'),
                                        ),
                                        FilledButton(
                                          onPressed: () => Navigator.pop(context, true),
                                          style: FilledButton.styleFrom(
                                            backgroundColor: theme.colorScheme.error,
                                          ),
                                          child: const Text('Delete'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (confirm == true) {
                                    ref.read(birthdayListProvider.notifier).deleteBirthday(birthday.id);
                                  }
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit, size: 20),
                                      SizedBox(width: 8),
                                      Text('Edit'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete, size: 20, color: Colors.red),
                                      SizedBox(width: 8),
                                      Text('Delete', style: TextStyle(color: Colors.red)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const BirthdayFormScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
