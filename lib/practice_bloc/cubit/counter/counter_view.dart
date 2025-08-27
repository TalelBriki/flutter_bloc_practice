import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_cubit.dart';

class CounterView extends StatelessWidget {
  const CounterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CounterCubit,int>(
          builder: (context,state){
        return Center(
          child: Text(state.toString(),
          style: TextStyle(fontSize: 30),
          ),
        );
      }),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FloatingActionButton(onPressed: (){
            context.read<CounterCubit>().incrementCounter();
          },child: Icon(Icons.add),),
          SizedBox(width: 10,),
          FloatingActionButton(onPressed: (){
            context.read<CounterCubit>().decrementCounter();
          },child: Icon(Icons.remove),)
        ],
      ),
    );
  }
}
