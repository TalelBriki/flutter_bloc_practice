abstract class CharacterEvents {}

class CharactersFetched extends CharacterEvents{}
class CharactersInitial extends CharacterEvents{}
class CharactersRefreshed extends CharacterEvents{}

class SearchQueryChanged extends CharacterEvents{
  final String query;
  SearchQueryChanged(this.query);
}

class HouseFilterChanged extends CharacterEvents{
  final String house;
  HouseFilterChanged(this.house);
}

class FavoriteToggled extends CharacterEvents{
  final String id;
  FavoriteToggled(this.id);

}
