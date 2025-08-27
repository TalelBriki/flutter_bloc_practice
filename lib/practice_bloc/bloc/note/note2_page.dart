import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'note2_bloc.dart';
import 'note2_view.dart';


class Note2Page extends StatelessWidget {
  const Note2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<Note2Bloc>(
      create: (context)=>Note2Bloc(),
      child: Note2View(),
    );
  }
}
