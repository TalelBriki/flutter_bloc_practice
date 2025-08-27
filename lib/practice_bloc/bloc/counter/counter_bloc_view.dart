import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_bloc.dart';
import 'counter_event.dart';

class CounterBlocView extends StatelessWidget {
  const CounterBlocView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: BlocBuilder<CounterBloc,int>(
          buildWhen: (previousState, state) {
            // return true/false to determine whether or not
            // to rebuild the widget with state
           return state%2==0;
          },
          builder:(context,state)
      {
        return Center(
          child: Text("$state"),
        );
      }
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(onPressed: (){
            context.read<CounterBloc>().add(CounterIncrementPressed());
          },child: Icon(Icons.add),),
          SizedBox(width: 10,),
          FloatingActionButton(onPressed: (){
            context.read<CounterBloc>().add(CounterDecrementPressed());
          },child: Icon(Icons.remove),)
        ],
      ),
    );
  }
}
