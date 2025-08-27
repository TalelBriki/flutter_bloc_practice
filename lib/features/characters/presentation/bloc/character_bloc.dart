import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_practice_bloc/features/characters/presentation/bloc/character_events.dart';

import '../../data/repositories/character_repository.dart';
import 'characters_state.dart';

class CharacterBloc extends Bloc<CharacterEvents, CharactersState> {

  final CharacterRepositoryImpl repository;

  CharacterBloc({required this.repository}) : super(CharactersState.initial()) {
    on<CharactersFetched>(_onCharactersFetched);


    on<HouseFilterChanged>((event, emit) {
      final filtered = state.listOfCharacters
          .where((c) => c.house == event.house || event.house.isEmpty)
          .toList();
      emit(state.copyWith(
        filteredItems: filtered,
        selectedHouse: event.house,
      ));
    });
    on<CharactersInitial>((event, emit) {
    });

    on<FavoriteToggled>((event, emit) async {
      await repository.setFavorite(event.id);

      final updatedList = state.listOfCharacters.map((c) {
        if (c.id == event.id) {
          return c.copyWith(isFavorite: !c.isFavorite);
        }
        return c;
      }).toList();

      emit(state.copyWith(
        listOfCharacters: updatedList,
        filteredItems: updatedList, // optional: keep filter applied
      ));
    });

  }

  Future<void> _onCharactersFetched(
      CharactersFetched event, Emitter<CharactersState> emit) async {
    // Step 1: Emit loading
    emit(state.copyWith(status: CharactersStatus.loading));

    try {
      // Step 2: Fetch characters from repository
      final characters = await repository.getCharacters();

      // Step 3: Emit success / empty
      if (characters.isEmpty) {
        emit(state.copyWith(status: CharactersStatus.empty));
      } else {
        emit(state.copyWith(
          listOfCharacters: characters,
          filteredItems: characters,
          status: CharactersStatus.success,
        ));
      }
    } catch (e) {
      // Step 4: Emit error
      emit(state.copyWith(
          status: CharactersStatus.error, errorMessage: e.toString()));
    }
  }
}
