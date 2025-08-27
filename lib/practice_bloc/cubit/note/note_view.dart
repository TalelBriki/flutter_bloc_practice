import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'note.dart';
import 'note_cubit.dart';

class NoteView extends StatelessWidget {
  final TextEditingController textEditingController = TextEditingController();

  NoteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Notes")),
      body: BlocBuilder<NoteCubit, List<Note>>(
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                // input + add button
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: textEditingController,
                        decoration: const InputDecoration(
                          hintText: "Enter a note...",
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {
                        final text = textEditingController.text.trim();
                        if (text.isNotEmpty) {
                          context.read<NoteCubit>().addNote(Note(text,text,false));
                          textEditingController.clear();
                        }
                      },
                      child: const Text("Add"),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // notes list
                Expanded(
                  child: state.isEmpty
                      ? const Center(
                    child: Text(
                      "No notes yet. Add one!",
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                      : ListView.separated(
                    itemCount: state.length,
                    separatorBuilder: (_, __) => const Divider(),
                    itemBuilder: (context, index) {
                      final note = state[index];
                      return ListTile(
                        title: Text(note.title),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            context.read<NoteCubit>().removeNoteAt(state.indexOf(note));
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
