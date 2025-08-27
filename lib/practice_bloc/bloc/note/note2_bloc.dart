import 'package:flutter_bloc/flutter_bloc.dart';

import 'note2_event.dart';
import 'note_2.dart';

class Note2Bloc extends Bloc<Note2Event,List<Note2>>{

  Note2Bloc() : super([]) {
    // Add note
    on<OnNote2EventAdd>((event, emit) {
      emit([...state, event.note]);
    });

    // Remove note by index
    on<OnNote2EventRemove>((event, emit) {
      final updated = List.of(state)..removeAt(event.index);
      emit(updated);
    });

    on<OnNote2EventToggle>((event, emit) {
      final updated = List.of(state);
      final note = updated[event.index];
      updated[event.index] = note.copyWith(isNoteAchieved: !note.isNoteAchieved);
      emit(updated);
    });
  }


}