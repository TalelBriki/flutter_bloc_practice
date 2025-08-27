class Note2 {
  String noteTitle;
  String noteDesc;
  String icon;
  bool isNoteAchieved;

  Note2(this.noteTitle, this.noteDesc, this.icon, this.isNoteAchieved);

  // Equality check
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Note2 &&
        other.noteTitle == noteTitle &&
        other.noteDesc == noteDesc &&
        other.isNoteAchieved == isNoteAchieved;
  }

  // Hashcode (important when using in sets/maps/bloc state)
  @override
  int get hashCode => Object.hash(noteTitle, noteDesc,icon,isNoteAchieved,);


  Note2 copyWith({
    String? noteTitle,
    String? noteDesc,
    String? icon,
    bool? isNoteAchieved,
  }) {
    return Note2(
      noteTitle ?? this.noteTitle,
      noteDesc ?? this.noteDesc,
      icon ?? this.icon,
      isNoteAchieved ?? this.isNoteAchieved,
    );
  }
}