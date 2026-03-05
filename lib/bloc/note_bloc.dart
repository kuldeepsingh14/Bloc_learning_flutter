import 'package:flutter_bloc/flutter_bloc.dart';
import 'note_event.dart';
import 'note_state.dart';
import '../data/respo/note_repo.dart';
import '../data/model/note_model.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final NoteRepository repository;
  List<Note> notesCache = [];

  NoteBloc(this.repository) : super(NoteInitial()) {
    on<FetchNotes>(_onFetchNotes);
    on<AddNote>(_onAddNote);
    on<DeleteNote>(_onDeleteNote);
  }

  Future<void> _onFetchNotes(FetchNotes event, Emitter<NoteState> emit) async {
    emit(NoteLoading());
    try {
      notesCache = await repository.getNotes();
      emit(NoteLoaded(notesCache));
    } catch (e) {
      emit(NoteError("Failed to fetch notes"));
    }
  }

  void _onAddNote(AddNote event, Emitter<NoteState> emit) {
    notesCache.add(event.note);
    emit(NoteLoaded(List.from(notesCache)));
  }

  void _onDeleteNote(DeleteNote event, Emitter<NoteState> emit) {
    notesCache.removeWhere((note) => note.id == event.id);
    emit(NoteLoaded(List.from(notesCache)));
  }
}