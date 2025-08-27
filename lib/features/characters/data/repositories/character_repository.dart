import '../../domain/entities/character_entity.dart';
import '../../domain/repositories/character_repository.dart';
import '../datasources/remote_character_data_source.dart';

class CharacterRepositoryImpl implements CharacterRepository {
  final RemoteCharacterDataSource remote;
  List<String> _favoriteIds = []; // local memory favorites

  CharacterRepositoryImpl({required this.remote});

  @override
  Future<List<CharacterEntity>> getCharacters() async {
    final models = await remote.fetchCharacters();
    return models.map((e) => e.toEntity()).toList();
  }

  @override
  Future<void> setFavorite(String characterId) async {
    if (_favoriteIds.contains(characterId)) {
      _favoriteIds.remove(characterId);
    } else {
      _favoriteIds.add(characterId);
    }
  }
}
