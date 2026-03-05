import '../services/api_services.dart';
import "../model/note_model.dart";  

class NoteRepository{
    final ApiService apiServices;

    NoteRepository(this.apiServices);
    Future<List<Note>> getNotes() {
    return apiServices.fetchNotes();
  }
}