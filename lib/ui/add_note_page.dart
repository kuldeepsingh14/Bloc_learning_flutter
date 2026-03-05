import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/note_bloc.dart';
import '../bloc/note_event.dart';
import '../data/model/note_model.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A1B9A),
        title: const Text("Add Note",
        style: TextStyle(
          color: Color(0xFFF5F0E8),
        )),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
                
              controller: titleController,
              decoration: const InputDecoration(
                filled: true,
    fillColor: Colors.white,
                labelText: "Title",
                border: OutlineInputBorder(
 borderRadius: BorderRadius.all(Radius.circular(10)),

                ),
                
               
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: bodyController,
              maxLines: 4,
              decoration: const InputDecoration(
                filled: true,
    fillColor: Colors.white,
                labelText: "Body",
                border: OutlineInputBorder(
                     borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
               

              ),
            ),
            const SizedBox(height: 400),
            ElevatedButton(
               
              style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 16),

                backgroundColor: const Color(0xFF6A1B9A),
              ),
              onPressed: () {
                final newNote = Note(
                  id: DateTime.now().millisecondsSinceEpoch,
                  title: titleController.text,
                  body: bodyController.text,
                );

                context.read<NoteBloc>().add(AddNote(newNote));

                Navigator.pop(context); 
              },
              child: const Text("Save Note",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              )),
            ),
          ],
        ),
      ),
    );
  }
}
