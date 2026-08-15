import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notes_app/home_page.dart';
import 'package:notes_app/notes_database.dart';
import 'package:notes_app/second_page.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'package:get/get.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDatabase();
  runApp(const MyApp());
}

Future<void> copyDatabase() async {
  final dir = await getApplicationCacheDirectory();
  final path = join(dir.path, 'notes.db');

  print(dir);

  if (File(path).existsSync()) return;

  // copy from assests to this path
  ByteData data = await rootBundle.load('assets/databases/notes.db');
  List<int> bytes = data.buffer.asUint8List(
    data.offsetInBytes,
    data.lengthInBytes,
  );
  await File(path).writeAsBytes(bytes);
}

Future<void> initDatabase() async {
  await copyDatabase();

  //connect to database
  final dir = await getApplicationCacheDirectory();
  final dbPath = join(dir.path, 'notes.db');

   database = await $FloorNotesDatabase.databaseBuilder(dbPath).build();
  
}

late final NotesDatabase database;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage());

  }
}