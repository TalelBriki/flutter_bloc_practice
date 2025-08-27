import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<int>{
  ///should pass initial state
  CounterCubit(super.initialState);

  void incrementCounter()=>emit(state+1);
  void decrementCounter()=>emit(state-1);

}