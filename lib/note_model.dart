import 'package:db_exp_422/db_helper.dart';

class NoteModel{
  int? id;
  String title;
  String desc;
  String createdAt;

  NoteModel({
    this.id,
    required this.title,
    required this.desc,
    required this.createdAt,
  });

  ///toMapFromModel
  Map<String, dynamic> toMap(){
    return {
      DBHelper.columnNoteTitle : title,
      DBHelper.columnNoteDesc : desc,
      DBHelper.columnNoteCreatedAt : createdAt,
    };
  }

  ///fromMapToModel
  factory NoteModel.fromMap(Map<String, dynamic> map){
    return NoteModel(
        id: map[DBHelper.columnNoteId],
        title: map[DBHelper.columnNoteTitle],
        desc: map[DBHelper.columnNoteDesc],
        createdAt: map[DBHelper.columnNoteCreatedAt]);
  }

}