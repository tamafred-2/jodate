import 'package:flutter/material.dart';

class BirthdayAlertBanner extends StatelessWidget {
  final String name;
  final String? note;
  final VoidCallback onClose;

  const BirthdayAlertBanner({
    super.key,
    required this.name,
    this.note,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final hasNote = note != null && note!.trim().isNotEmpty;

    return Container(
      width: 320, // Clean compact width matching the screenshot proportion
      decoration: BoxDecoration(
        color: const Color(0xFF232227), // The exact dark theme color of the mockup card
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title: "🎂 It's [Name]'s Birthday!"
                  Row(
                    children: [
                      const Text(
                        '🎂',
                        style: TextStyle(fontSize: 22),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          "It's $name's Birthday!",
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Subtitle: "Wish them a happy birthday!"
                  Text(
                    'Wish them a happy birthday!',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.70),
                      fontSize: 14,
                    ),
                  ),
                  if (hasNote) ...[
                    const SizedBox(height: 16),
                    // Subtle Divider Line
                    Divider(
                      color: Colors.white.withValues(alpha: 0.15),
                      height: 1,
                      thickness: 1,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Text(
                          'Note:',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            note!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            // Top-right close icon (no circular background, matching the mockup)
            Positioned(
              top: 16,
              right: 16,
              child: GestureDetector(
                onTap: onClose,
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Icon(
                    Icons.close,
                    size: 20,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
