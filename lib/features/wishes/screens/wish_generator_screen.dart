import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:jodate/features/birthdays/providers/birthday_provider.dart';
import 'package:jodate/features/birthdays/providers/filter_provider.dart';

class WishGeneratorScreen extends ConsumerStatefulWidget {
  const WishGeneratorScreen({super.key});

  @override
  ConsumerState<WishGeneratorScreen> createState() => _WishGeneratorScreenState();
}

class _WishGeneratorScreenState extends ConsumerState<WishGeneratorScreen> {
  int? _selectedBirthdayId;
  String _customName = '';
  String _selectedTone = 'Heartfelt';
  String _generatedWish = '';

  final List<String> _tones = ['Heartfelt', 'Funny', 'Short', 'Professional'];

  @override
  void initState() {
    super.initState();
    _generateWish();
  }

  void _generateWish() {
    final birthdaysState = ref.read(birthdayListProvider);
    final birthdays = birthdaysState.value ?? [];

    String name = 'my friend';
    String relationship = 'friend';
    int? age;

    if (_selectedBirthdayId != null) {
      final b = birthdays.firstWhere((element) => element.id == _selectedBirthdayId);
      name = b.name;
      relationship = b.relationship?.toLowerCase() ?? 'friend';
      age = calculateTurningAge(b.birthDate); // Turning age
    } else if (_customName.trim().isNotEmpty) {
      name = _customName.trim();
    }

    final templates = {
      'Heartfelt': [
        'Happy Birthday $name! Wishing you a year filled with love, laughter, and endless happiness. You mean so much to me!',
        'To a wonderful $relationship, Happy Birthday $name! May this new chapter of your life${age != null ? ' (turning $age!)' : ''} bring you joy, good health, and all the success you deserve.',
        'Happy Birthday, $name! I hope your day is as bright and wonderful as your presence is in my life. Thank you for being such an amazing $relationship.',
      ],
      'Funny': [
        'Happy Birthday $name! Don\'t think of it as getting older, think of it as becoming a classic! Hope you have a blast today!',
        'Happy Birthday $name! Another year wiser? Or just another year closer to shouting at kids to get off your lawn? Either way, have a great one!',
        'Happy Birthday, $name! ${age != null ? 'Congrats on turning $age!' : ''} You\'re not old, you\'ve just been young for a very long time.',
      ],
      'Short': [
        'Wishing you the happiest of birthdays, $name! Have a wonderful day!',
        'Happy Birthday, $name! Cheers to another great year of life.',
        'Happy Birthday $name! Hope you enjoy your special day to the fullest!',
      ],
      'Professional': [
        'Dear $name, wishing you a very Happy Birthday and continued success in the year ahead. Enjoy your special day!',
        'Happy Birthday, $name! It is a pleasure working with you. Best wishes for a wonderful day and a successful year ahead.',
        'Wishing you a very happy birthday, $name. May the upcoming year bring you new opportunities and success.',
      ],
    };

    final list = templates[_selectedTone] ?? templates['Heartfelt']!;
    // Get a stable index or just pick one. We can pick one based on the hashCode of the tone and name.
    final index = (name.hashCode + _selectedTone.hashCode) % list.length;
    setState(() {
      _generatedWish = list[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final birthdaysState = ref.watch(birthdayListProvider);
    final birthdays = birthdaysState.value ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Wish Generator'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Card(
            elevation: 0,
            color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.3),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.auto_awesome, color: theme.colorScheme.primary),
                      const SizedBox(width: 12),
                      Text(
                        'Personalized Birthday Wishes',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select a birthday contact or enter a custom name, choose a tone, and generate a customized message instantly.',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<int?>(
            value: _selectedBirthdayId,
            decoration: const InputDecoration(
              labelText: 'Select Contact',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_outline),
            ),
            items: [
              const DropdownMenuItem<int?>(
                value: null,
                child: Text('Custom Name (Enter Below)'),
              ),
              ...birthdays.map((b) => DropdownMenuItem<int?>(
                    value: b.id,
                    child: Text('${b.name} (${b.relationship ?? 'Friend'})'),
                  )),
            ],
            onChanged: (value) {
              setState(() {
                _selectedBirthdayId = value;
              });
              _generateWish();
            },
          ),
          if (_selectedBirthdayId == null) ...[
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: 'Enter Custom Name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.text_fields),
              ),
              onChanged: (value) {
                setState(() {
                  _customName = value;
                });
                _generateWish();
              },
            ),
          ],
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _selectedTone,
            decoration: const InputDecoration(
              labelText: 'Tone / Mood',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.mood),
            ),
            items: _tones.map((tone) => DropdownMenuItem<String>(
                  value: tone,
                  child: Text(tone),
                )).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _selectedTone = value;
                });
                _generateWish();
              }
            },
          ),
          const SizedBox(height: 24),
          Text(
            'Generated Message',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: theme.colorScheme.outlineVariant,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    _generatedWish.isNotEmpty
                        ? _generatedWish
                        : 'Choose options above to generate a wish.',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton.filledTonal(
                        onPressed: _generatedWish.isEmpty
                            ? null
                            : () {
                                Clipboard.setData(ClipboardData(text: _generatedWish));
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Copied to clipboard!')),
                                );
                              },
                        icon: const Icon(Icons.copy),
                        tooltip: 'Copy Message',
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        onPressed: _generatedWish.isEmpty
                            ? null
                            : () {
                                Share.share(_generatedWish);
                              },
                        icon: const Icon(Icons.share),
                        tooltip: 'Share Message',
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
