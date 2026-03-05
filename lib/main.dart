import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/note_bloc.dart';
import 'bloc/note_event.dart';
import 'data/respo/note_repo.dart';
import 'data/services/api_services.dart';
import 'ui/note_page_view.dart';

void main() {
  final repository = NoteRepository(ApiService());

  runApp(
    BlocProvider(
      create: (_) => NoteBloc(repository)..add(FetchNotes()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NotesPage(),
    );
  }
}
