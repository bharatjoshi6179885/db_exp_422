import 'package:db_exp_422/cubit/note_state.dart';
import 'package:db_exp_422/db_helper.dart';
import 'package:db_exp_422/note_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NoteCubit extends Cubit<NoteState> {
  DBHelper dbHelper;

  NoteCubit({required this.dbHelper}) : super(NoteState(mNotes: []));

  ///add note
  addNote({required NoteModel mNote}) async {
    bool isAdded = await dbHelper.insertNote(newNote: mNote);
    if (isAdded) {
      fetchInitialNotes();
    }
  }


  

  fetchInitialNotes() async {
    var allNotes = await dbHelper.fetchAllNotes();
    emit(NoteState(mNotes: allNotes));
  }

  updateNote({required updatedNote, required int id}) async{
    bool isUpdate = await dbHelper.updateNote(updateNote: updatedNote, id: id);

    if(isUpdate){
      fetchInitialNotes();
    }
  }

  ///delete
///TodoApp + DB + CUBIT
///QuizApp + DB + CUBIT
}
