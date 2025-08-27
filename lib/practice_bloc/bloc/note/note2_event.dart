// note2_event.dart
import 'note_2.dart';

abstract class Note2Event {}

class OnNote2EventAdd extends Note2Event {
  final Note2 note;
  OnNote2EventAdd(this.note);
}

class OnNote2EventRemove extends Note2Event {
  final int index; // or Note2 note
  OnNote2EventRemove(this.index);
}

class OnNote2EventToggle extends Note2Event {
  final int index;
  OnNote2EventToggle(this.index);
}
