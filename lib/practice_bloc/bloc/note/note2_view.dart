import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'note2_bloc.dart';
import 'note2_event.dart';
import 'note_2.dart';

class Note2View extends StatefulWidget {
  const Note2View({super.key});

  @override
  State<Note2View> createState() => _Note2ViewState();
}

class _Note2ViewState extends State<Note2View> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  void _openAddNoteSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                prefixIcon: Icon(Icons.title),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: "Description",
                prefixIcon: Icon(Icons.description),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                if (titleController.text.trim().isEmpty) return;
                context.read<Note2Bloc>().add(
                  OnNote2EventAdd(
                    Note2(
                      titleController.text.trim(),
                      descriptionController.text.trim(),
                      "📝",
                      false,
                    ),
                  ),
                );
                titleController.clear();
                descriptionController.clear();
                Navigator.pop(context);
              },
              icon: const Icon(Icons.add),
              label: const Text("Add Note"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text("My Notes"),
        centerTitle: true,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddNoteSheet(context),
        label: const Text("Add Note"),
        icon: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<Note2Bloc, List<Note2>>(
          builder: (context, state) {
            if (state.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.note_alt_outlined,
                        size: 80, color: Colors.grey.shade400),
                    const SizedBox(height: 12),
                    Text(
                      "No notes yet",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.separated(
              itemCount: state.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final note = state[index];
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    leading: CircleAvatar(
                      backgroundColor: note.isNoteAchieved
                          ? Colors.green.withValues(alpha: 0.15)
                          : Colors.blue.withValues(alpha: 0.15),
                      child: Text(
                        note.icon.isNotEmpty ? note.icon : "📝",
                        style: const TextStyle(fontSize: 20),
                      ),
                    ),
                    title: Text(
                      note.noteTitle,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        decoration: note.isNoteAchieved
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    subtitle: Text(
                      note.noteDesc,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        decoration: note.isNoteAchieved
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          value: note.isNoteAchieved,
                          onChanged: (_) {
                            context
                                .read<Note2Bloc>()
                                .add(OnNote2EventToggle(index));
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            context
                                .read<Note2Bloc>()
                                .add(OnNote2EventRemove(index));
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
