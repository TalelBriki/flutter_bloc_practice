import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_practice_bloc/features/characters/presentation/bloc/character_bloc.dart';

import '../bloc/character_events.dart';

class CharacterCard extends StatelessWidget {
  final String id;
  final String name;
  final String house;
  final String imageUrl;
  final bool alive;
  final bool wizard;
  final bool isFavorite;

  const CharacterCard({
    super.key,
    required this.id,
    required this.name,
    required this.house,
    required this.imageUrl,
    required this.alive,
    required this.wizard,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: InkWell(
        onTap: () {
          context.read<CharacterBloc>().add(FavoriteToggled(id));
        }, // navigate to details
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: imageUrl.isEmpty
                  ? const ColoredBox(color: Colors.grey,
                  child: SizedBox.expand())
                  : Image.network(imageUrl, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        isFavorite ? Icons.bookmark : Icons.bookmark_border,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (house.isNotEmpty)
                        Chip(label: Text(house)),
                      Chip(label: Text(alive ? "Alive" : "Deceased")),
                      if (wizard) const Chip(label: Text("Wizard")),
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
