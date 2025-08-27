import '../entities/character_entity.dart';
import '../repositories/character_repository.dart';

class SetFavoriteCharacter {
  final CharacterRepository repository;

  SetFavoriteCharacter(this.repository);

  Future<void> call(String characterId) async {
    await repository.setFavorite(characterId);
  }
}
