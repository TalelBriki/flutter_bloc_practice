import '../../domain/entities/character_entity.dart';

class WandModel extends WandEntity {
  WandModel({
    required super.wood,
    required super.core,
    super.length,
  });

  factory WandModel.fromJson(Map<String, dynamic> json) {
    return WandModel(
      wood: json['wood'] ?? '',
      core: json['core'] ?? '',
      length: (json['length'] is int)
          ? (json['length'] as int).toDouble()
          : (json['length'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() => {
    'wood': wood,
    'core': core,
    'length': length,
  };
}

class CharacterModel extends CharacterEntity {
  CharacterModel({
    required super.id,
    required super.name,
    required super.alternateNames,
    required super.species,
    required super.gender,
    required super.house,
    super.dateOfBirth,
    super.yearOfBirth,
    required super.wizard,
    required super.ancestry,
    required super.eyeColour,
    required super.hairColour,
    required super.wand,
    required super.patronus,
    required super.hogwartsStudent,
    required super.hogwartsStaff,
    required super.actor,
    required super.alternateActors,
    required super.alive,
    required super.image,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      alternateNames: List<String>.from(json['alternate_names'] ?? []),
      species: json['species'] ?? '',
      gender: json['gender'] ?? '',
      house: json['house'] ?? '',
      dateOfBirth: json['dateOfBirth'],
      yearOfBirth: json['yearOfBirth'],
      wizard: json['wizard'] ?? false,
      ancestry: json['ancestry'] ?? '',
      eyeColour: json['eyeColour'] ?? '',
      hairColour: json['hairColour'] ?? '',
      wand: WandModel.fromJson(json['wand'] ?? {}),
      patronus: json['patronus'] ?? '',
      hogwartsStudent: json['hogwartsStudent'] ?? false,
      hogwartsStaff: json['hogwartsStaff'] ?? false,
      actor: json['actor'] ?? '',
      alternateActors: List<String>.from(json['alternate_actors'] ?? []),
      alive: json['alive'] ?? false,
      image: json['image'] ?? '',
    );
  }

  CharacterEntity toEntity() {
    return CharacterEntity(
      id: id,
      name: name,
      alternateNames: alternateNames,
      species: species,
      gender: gender,
      house: house,
      dateOfBirth: dateOfBirth,
      yearOfBirth: yearOfBirth,
      wizard: wizard,
      ancestry: ancestry,
      eyeColour: eyeColour,
      hairColour: hairColour,
      wand: wand,
      patronus: patronus,
      hogwartsStudent: hogwartsStudent,
      hogwartsStaff: hogwartsStaff,
      actor: actor,
      alternateActors: alternateActors,
      alive: alive,
      image: image,
      isFavorite: false, // initial state
    );
  }
}
