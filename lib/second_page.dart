import 'package:dartx/dartx.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:notes_app/main.dart';
import 'package:notes_app/notes.dart';

class SecondPage extends StatelessWidget {
  SecondPage({super.key});

  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final searchController = TextEditingController();
  
  final isChecked = false.obs;
  final userLocation = ''.obs;
  final isLoading = false.obs;

  @override
  Widget build(BuildContext context) {
    notes? searchNote;

    void showSnack(String message, {bool success = true}) {
      Get.snackbar(
        success ? 'Success' : 'Error',
        message,
        backgroundColor:
            (success ? const Color(0xFFDFF6DD) : const Color(0xFFFDE2E4))
                .withOpacity(.8),
        colorText: const Color.fromARGB(255, 34, 48, 61),
        snackPosition: SnackPosition.TOP,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
        borderRadius: 10,
        isDismissible: true,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Modify Notes',
          style: TextStyle(
            color: Color.fromARGB(255, 34, 48, 61),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFE9ACB1),
        elevation: 0,
      ),
      backgroundColor: const Color.fromARGB(255, 249, 245, 245),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔍 Search box
              TextField(
                controller: searchController,
                decoration: InputDecoration(
                  labelText: 'Search by ID',
                  labelStyle: const TextStyle(
                    color: Color.fromARGB(255, 34, 48, 61),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () async {
                      if (searchController.text.isEmpty) {
                        showSnack('Please enter an ID', success: false);
                        return;
                      }

                      if (int.tryParse(searchController.text) == null) {
                        showSnack('Please enter a valid numeric ID',
                            success: false);
                        return;
                      }

                      final data = await database.notesDao
                          .selectNoteById(searchController.text.toInt());
                      searchNote = data;

                      if (data != null) {
                        titleController.text = data.title;
                        contentController.text = data.content;
                        userLocation.value = data.location ?? '';
                        isChecked.value =
                            (data.location != null && data.location!.isNotEmpty);
                        showSnack('Note found ✅');
                      } else {
                        titleController.clear();
                        contentController.clear();
                        userLocation.value = '';
                        isChecked.value = false;
                        showSnack('No note found with that ID', success: false);
                      }
                    },
                    icon: const Icon(Icons.search),
                    color: const Color.fromARGB(255, 34, 48, 61),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  enabledBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(0xFFE9ACB1),
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Color(0xFFE9ACB1),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),

              const SizedBox(height: 20),
              const SizedBox(height: 10),

              // 📝 Title field
              _buildTextField(
                controller: titleController,
                label: 'Title',
              ),
              const SizedBox(height: 16),

              // 🧾 Content field
              _buildTextField(
                controller: contentController,
                label: 'Content',
                maxLines: 5,
              ),

              const SizedBox(height: 12),

              // ✅ Checkbox 
              Obx(
                () => Card(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: CheckboxListTile(
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    title: const Text(
                      "Allow Location Access",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color.fromARGB(255, 34, 48, 61),
                      ),
                    ),
                    subtitle: const Text(
                      "Enable this option to let the app access your location when needed.",
                      style: TextStyle(fontSize: 13),
                    ),
                    value: isChecked.value,
                    activeColor: const Color(0xFFE9ACB1),
                    onChanged: (val) async {
                      isChecked.value = val!;
                      if (isChecked.value) {
                        await getLocation();
                      } else {
                        userLocation.value = '';
                      }
                    },
                  ),
                ),
              ),

              // 📍 Location or loader
              Obx(
                () => Padding(
                  padding: const EdgeInsets.only(left: 12, top: 6, bottom: 8),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: isLoading.value
                        ? Row(
                            children: const [
                              SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Color(0xFFE9ACB1),
                                ),
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Fetching location...",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color.fromARGB(255, 43, 57, 70),
                                ),
                              ),
                            ],
                          )
                        : (userLocation.value.isNotEmpty
                            ? Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      color: Color(0xFFE9ACB1), size: 20),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      userLocation.value,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Color.fromARGB(255, 43, 57, 70),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : const SizedBox.shrink()),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(
                    text: 'Save',
                    icon: Icons.save_rounded,
                    bgColor: const Color(0xFFB4E197), 
                    textColor: const Color.fromARGB(255, 34, 48, 61),
                    onTap: () async {
                      if (titleController.text.isEmpty ||
                          contentController.text.isEmpty) {
                        showSnack('Please fill all fields', success: false);
                        return;
                      }

                      if (searchNote == null) {
                        final addNote = notes(
                          title: titleController.text,
                          content: contentController.text,
                          location: userLocation.value,
                        );
                        final id = await database.notesDao.insertNote(addNote);
                        showSnack(
                          id > 0
                              ? 'Note saved successfully'
                              : 'Error saving note',
                          success: id > 0,
                        );
                      } else {
                        searchNote!.title = titleController.text;
                        searchNote!.content = contentController.text;
                        searchNote!.location = userLocation.value;
                        final id =
                            await database.notesDao.insertNote(searchNote!);
                        showSnack(
                          id > 0
                              ? 'Note updated successfully'
                              : 'Error updating note',
                          success: id > 0,
                        );
                        searchNote = null;
                      }
                    },
                  ),
                  _buildButton(
                    text: 'Delete',
                    icon: Icons.delete_rounded,
                    bgColor: const Color.fromARGB(255, 251, 150, 150), 
                    textColor: const Color.fromARGB(255, 34, 48, 61),
                    onTap: () async {
                      if (searchNote == null) {
                        showSnack('Please search for a note first',
                            success: false);
                        return;
                      }

                      final id = await database.notesDao.deleteNote(searchNote!);
                      showSnack(
                        id > 0
                            ? 'Note deleted successfully'
                            : 'Error deleting note',
                        success: id > 0,
                      );
                      searchNote = null;
                      titleController.clear();
                      contentController.clear();
                      searchController.clear();
                      userLocation.value = '';
                      isChecked.value = false;
                    },
                  ),
                ],
              ),
              
            ],
          ),
        ),
      ),
    );
  }

  
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Color.fromARGB(255, 34, 48, 61),
        ),
        filled: true,
        fillColor: Colors.white,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFFE9ACB1),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: Color(0xFFE9ACB1),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }


  Widget _buildButton({
    required String text,
    required IconData icon,
    required VoidCallback onTap,
    required Color bgColor,
    required Color textColor,
    Color? borderColor,
  }) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: textColor, size: 20),
      label: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        elevation: 0,
        side: borderColor != null
            ? BorderSide(color: borderColor, width: 1.5)
            : null,
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // 📍 Location fetch
  Future<void> getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    isLoading.value = true;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      isLoading.value = false;
      Get.snackbar('Error', 'Location services are disabled.');
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        isLoading.value = false;
        Get.snackbar('Error', 'Location permissions are denied');
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      isLoading.value = false;
      Get.snackbar(
        'Error',
        'Location permissions are permanently denied, we cannot request permissions.',
      );
      return;
    }

    final position = await Geolocator.getCurrentPosition();
    final places =
        await placemarkFromCoordinates(position.latitude, position.longitude);

    final address = '${places.first.locality}, ${places.first.country}';
    userLocation.value = address;

    isLoading.value = false;
  }
}