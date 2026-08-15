import 'package:flutter/material.dart';
import 'package:notes_app/notes.dart';

class NoteDetailsPage extends StatelessWidget {
  final notes note;

  const NoteDetailsPage({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 245, 245),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFE9ACB1),
        title: const Text(
          'Note Details',
          style: TextStyle(
            color: Color.fromARGB(255, 34, 48, 61),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE9ACB1).withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min, 
            children: [
              Text(
                note.title ?? "No Title",
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 34, 48, 61),
                ),
              ),
              const SizedBox(height: 16),
              Divider(
                color: const Color(0xFFE9ACB1).withOpacity(0.6),
                thickness: 2,
              ),
              const SizedBox(height: 16),
              Text(
                note.content ?? "No Content",
                style: const TextStyle(
                  fontSize: 18,
                  height: 1.5,
                  color: Color.fromARGB(255, 43, 57, 70),
                ),
              ),
              if (note.location != null && note.location!.isNotEmpty) ...[
                const SizedBox(height: 24),
                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1F3),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0xFFE9ACB1),
                      width: 1.2,
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  child: Row(
                    children: [
                      const Icon(Icons.location_on,
                          color: Color(0xFFE9ACB1), size: 22),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          note.location!,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 70, 83, 95),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
