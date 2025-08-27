import 'package:flutter_practice_bloc/features/characters/domain/entities/character_entity.dart';

enum CharactersStatus { initial, loading, success, empty, error }

extension CharactersStatusX on CharactersStatus {
  bool get isInitial => this == CharactersStatus.initial;
  bool get isSuccess => this == CharactersStatus.success;
  bool get isError => this == CharactersStatus.error;
  bool get isLoading => this == CharactersStatus.loading;
  bool get isEmpty => this == CharactersStatus.empty;
}

class CharactersState {
  final List<CharacterEntity> listOfCharacters;
  final List<CharacterEntity> filteredItems;
  final String errorMessage;
  final int page;
  final bool hasMore;
  final CharactersStatus status;
  final String selectedHouse;

  const CharactersState({
    this.listOfCharacters = const [],
    this.filteredItems = const [],
    this.errorMessage = '',
    this.page = 1,
    this.hasMore = true,
    this.status = CharactersStatus.initial,
    this.selectedHouse = '', // add default

  });

  factory CharactersState.initial() => const CharactersState();

  CharactersState copyWith({
    List<CharacterEntity>? listOfCharacters,
    List<CharacterEntity>? filteredItems,
    String? errorMessage,
    int? page,
    bool? hasMore,
    CharactersStatus? status,
    String? selectedHouse,
  }) {
    return CharactersState(
      listOfCharacters: listOfCharacters ?? this.listOfCharacters,
      filteredItems: filteredItems ?? this.filteredItems,
      errorMessage: errorMessage ?? this.errorMessage,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      status: status ?? this.status,
      selectedHouse: selectedHouse ?? this.selectedHouse // add default

    );
  }
}

