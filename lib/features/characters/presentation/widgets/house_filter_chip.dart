import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/character_bloc.dart';
import '../bloc/character_events.dart';

class HouseFilterChip extends StatelessWidget {
  final String selectedHouse;
  const HouseFilterChip({super.key, required this.selectedHouse});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          for (var house in ['Gryffindor','Slytherin','Ravenclaw','Hufflepuff'])
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ChoiceChip(
                label: Text(house),
                selected: selectedHouse == house,
                onSelected: (_) {
                  context.read<CharacterBloc>().add(HouseFilterChanged(house));
                },
              ),
            ),
        ],
      ),
    );
  }
}

