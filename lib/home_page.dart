import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:notes_app/main.dart';
import 'package:notes_app/note_details.dart';
import 'package:notes_app/notes.dart';
import 'package:notes_app/second_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final allNotes = <notes>[].obs;
   
  @override
  void initState() {
    super.initState();
    loadNotes();

    
  }

  Future<void> loadNotes() async {
    final result = await database.notesDao.selectNotes();
    allNotes.assignAll(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Notes',
          style: TextStyle(
            color: Color.fromARGB(255, 34, 48, 61),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFE9ACB1),
      ),
      backgroundColor: const Color.fromARGB(255, 249, 245, 245),
      body: Obx(
        () => ListView.builder(
          padding: const EdgeInsets.all(15),
          itemCount: allNotes.length,
          itemBuilder: (context, index) {
            final note = allNotes[index];
            return InkWell(
              onTap: () {
                Get.to(() => NoteDetailsPage(note: note));
              },
              borderRadius: BorderRadius.circular(12),
              child: Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFFE9ACB1), width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              note.title ?? "No Title",
                              style: const TextStyle(
                                color: Color.fromARGB(255, 34, 48, 61),
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              note.content ?? "No Content",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 43, 57, 70),
                              ),
                            ),
                            if (note.location != null &&
                                note.location!.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Row(
                                  children: [
                                    const Icon(Icons.location_on,
                                        color: Color(0xFFE9ACB1), size: 20),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        note.location!,
                                        style: const TextStyle(
                                          fontSize: 14,
                                          color:
                                              Color.fromARGB(255, 90, 103, 114),
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.arrow_forward_ios,
                        color: Color(0xFFE9ACB1),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFE9ACB1),
        onPressed: () async {
          await Get.to(() => SecondPage());
          await loadNotes();
        },

        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
