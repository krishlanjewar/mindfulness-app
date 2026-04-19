import 'package:flutter/material.dart';
import '../../../data/models/ambience.dart';
import 'tag_chip.dart';

class AmbienceCard extends StatelessWidget {
  final Ambience ambience;
  final VoidCallback onTap;

  const AmbienceCard({
    super.key,
    required this.ambience,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _PlaceholderImage(type: ambience.imagePlaceholder),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ambience.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      TagChip(label: ambience.tag),
                      const Spacer(),
                      Text(
                        '${ambience.durationMinutes}m',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderImage extends StatelessWidget {
  final String type;

  const _PlaceholderImage({required this.type});

  @override
  Widget build(BuildContext context) {
    Color color;
    IconData icon;

    switch (type) {
      case 'forest':
        color = Colors.green.shade900;
        icon = Icons.forest;
      case 'rain':
        color = Colors.blue.shade900;
        icon = Icons.water_drop;
      case 'desert':
        color = Colors.orange.shade900;
        icon = Icons.wb_sunny;
      case 'ocean':
        color = Colors.cyan.shade900;
        icon = Icons.waves;
      case 'zen':
        color = Colors.teal.shade900;
        icon = Icons.spa;
      case 'space':
        color = Colors.indigo.shade900;
        icon = Icons.auto_awesome;
      default:
        color = Colors.grey.shade900;
        icon = Icons.image;
    }

    return Container(
      width: double.infinity,
      color: color,
      child: Center(
        child: Icon(icon, color: Colors.white24, size: 48),
      ),
    );
  }
}
