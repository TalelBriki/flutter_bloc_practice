import 'package:flutter_bloc/flutter_bloc.dart';

import 'note.dart';

class NoteCubit extends Cubit<List<Note>>{
  NoteCubit(super.initialState);


  void addNote(Note note){
    emit([...state,note]);
  }

  void removeNoteAt(int index){
    state.removeAt(index);
    emit([...state]);
  }

  void updateNoteToDone(int index){
    state[index].isDone=true;
    emit([...state]);
  }

}