import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_practice_bloc/practice_bloc/bloc/note/note2_page.dart';

import 'features/characters/data/datasources/remote_character_data_source.dart';
import 'features/characters/data/repositories/character_repository.dart';
import 'features/characters/presentation/bloc/character_bloc.dart';
import 'features/characters/presentation/bloc/character_events.dart';
import 'features/characters/presentation/bloc/characters_state.dart';
import 'features/characters/presentation/widgets/character_list_view.dart';
import 'features/characters/presentation/widgets/house_filter_chip.dart';


void main() {

  final remote = RemoteCharacterDataSource();
  final repository = CharacterRepositoryImpl(remote: remote);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<CharacterBloc>(
          create: (_) => CharacterBloc(repository: repository), // pass your repo
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    super.initState();
    context.read<CharacterBloc>().add(CharactersFetched());
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BlocBuilder<CharacterBloc, CharactersState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(title: const Text("Hogwarts Characters")),
            body: Column(
              children: [
                HouseFilterChip(selectedHouse: state.selectedHouse),
                Expanded(child: CharacterListView())
                // ListView of CharacterCard using state.filteredItems
              ],
            ),
          );
        },
      ),
    );
  }
}