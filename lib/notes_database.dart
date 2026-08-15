import 'package:floor/floor.dart';

import 'dart:async';
import 'package:floor/floor.dart';
import 'package:notes_app/notes.dart';
import 'package:notes_app/notes_dao.dart';

import 'package:sqflite/sqflite.dart' as sqflite;

part 'notes_database.g.dart';

@Database(version: 1, entities: [notes])
abstract class NotesDatabase extends FloorDatabase {
  NotesDao get notesDao; 
}
