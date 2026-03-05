import '../data/model/note_model.dart';


abstract class NoteEvent {}


class FetchNotes extends NoteEvent{}
class AddNote extends NoteEvent{
    final Note note;
    AddNote(this.note);
}
class DeleteNote extends NoteEvent{
    final  int id;
    DeleteNote(this.id);    
}