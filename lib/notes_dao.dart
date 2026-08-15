import 'package:floor/floor.dart';
import 'package:notes_app/notes.dart';

@dao
abstract class NotesDao {
  @Query('select * from notes')
  Future<List<notes>> selectNotes();

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<int> insertNote(notes addnote);

  @Query('select * from notes where id=:id')
  Future<notes?> selectNoteById(int id);

  @delete
  Future<int> deleteNote(notes note);

  @Query('DELETE FROM notes')
  Future<void> deleteAllNotes();

  
}
