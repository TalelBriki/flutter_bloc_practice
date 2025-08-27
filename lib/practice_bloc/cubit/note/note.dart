class Note {
  final String title;
  final String description;
   bool isDone;

   Note(this.title, this.description, this.isDone);

  // Equality check
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Note &&
        other.title == title &&
        other.description == description &&
        other.isDone == isDone;
  }

  // Hashcode (important when using in sets/maps/bloc state)
  @override
  int get hashCode => Object.hash(title, description, isDone);

  // CopyWith helper
  Note copyWith({
    String? title,
    String? description,
    bool? isDone,
  }) {
    return Note(
      title ?? this.title,
      description ?? this.description,
      isDone ?? this.isDone,
    );
  }

  @override
  String toString() =>
      'Note(title: $title, description: $description, isDone: $isDone)';
}
