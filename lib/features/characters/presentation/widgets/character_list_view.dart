import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/character_bloc.dart';
import '../bloc/characters_state.dart';
import 'character_card.dart';

class CharacterListView extends StatelessWidget {
  const CharacterListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CharacterBloc, CharactersState>(
      builder: (context, state) {
        if (state.status.isLoading||state.status.isInitial) {
          return const Center(child: CircularProgressIndicator());
        } else if (state.status.isSuccess) {
          final characters = state.filteredItems;
          return ListView.builder(
            itemCount: characters.length,
            itemBuilder: (context, index) {
              final character = characters[index];
              return CharacterCard(alive: character.alive,
                id: character.id,
                house: character.house,imageUrl: character.image,
              isFavorite: character.isFavorite,
                name: character.name,
                wizard: character.wizard,
              );
            },
          );
        } else if (state.status.isError) {
          return Center(child: Text(state.errorMessage));
        }
        return const SizedBox.shrink();
      },
    );
  }
}
