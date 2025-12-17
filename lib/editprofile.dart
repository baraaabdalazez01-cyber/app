import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Editprofile extends StatefulWidget {
  const Editprofile({super.key});

  @override
  State<Editprofile> createState() => _EditprofileState();
}

class _EditprofileState extends State<Editprofile> {
  DateTime date = DateTime.now();
  File? imageFile;
  File? idImageFile;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController firstName = TextEditingController();
  final TextEditingController lastName = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // تحميل البيانات المحفوظة عند فتح الصفحة
  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      firstName.text = prefs.getString('firstName') ?? '';
      lastName.text = prefs.getString('lastName') ?? '';

      final bdayString = prefs.getString('birthday');
      if (bdayString != null && bdayString.isNotEmpty) {
        date = DateTime.tryParse(bdayString) ?? DateTime.now();
      }

      final imagePath = prefs.getString('imagePath');
      if (imagePath != null && File(imagePath).existsSync()) {
        imageFile = File(imagePath);
      }

      final idPath = prefs.getString('idImagePath');
      if (idPath != null && File(idPath).existsSync()) {
        idImageFile = File(idPath);
      }
    });
  }

  
  Future pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => imageFile = File(picked.path));
  }

  Future pickIdImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) setState(() => idImageFile = File(picked.path));
  }

  Future<String> saveFileLocally(File file, String filename) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = '${dir.path}/$filename';
    final newFile = await file.copy(path);
    return newFile.path;
  }

  Future<void> saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('firstName', firstName.text);
    prefs.setString('lastName', lastName.text);
    prefs.setString('birthday', date.toIso8601String());

    if (imageFile != null) {
      final path = await saveFileLocally(imageFile!, 'profile_image.png');
      prefs.setString('imagePath', path);
    }

    if (idImageFile != null) {
      final path = await saveFileLocally(idImageFile!, 'id_image.png');
      prefs.setString('idImagePath', path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          "Profile",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.grey[100],
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 10),
              InkWell(
                onTap: pickImage,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color.fromARGB(255, 38, 9, 201),
                  ),
                  child: imageFile == null
                      ? const Icon(Icons.person, size: 40, color: Colors.white)
                      : ClipOval(
                          child: Image.file(
                            imageFile!,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 25),
              buildLabel("First Name"),
              buildField(
                controller: firstName,
                hint: "First Name",
                validator: (v) {
                  if (v == null || v.isEmpty) return "First name required";
                  return null;
                },
              ),
              buildLabel("Last Name"),
              buildField(
                controller: lastName,
                hint: "Last Name",
                validator: (v) {
                  if (v == null || v.isEmpty) return "Last name required";
                  return null;
                },
              ),
              buildLabel("ID Card Image"),
              InkWell(
                onTap: pickIdImage,
                child: Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: idImageFile == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(
                              Icons.upload_file,
                              size: 40,
                              color: Colors.grey,
                            ),
                            SizedBox(height: 8),
                            Text(
                              "Upload ID Image",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(idImageFile!, fit: BoxFit.cover),
                        ),
                ),
              ),
              const SizedBox(height: 20),
              buildLabel("Birthday"),
              buildField(
                hint: "${date.day}/${date.month}/${date.year}",
                enabled: false,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  DateTime? newDate = await showDatePicker(
                    context: context,
                    initialDate: date,
                    firstDate: DateTime(1960),
                    lastDate: DateTime(2030),
                  );
                  if (newDate != null) setState(() => date = newDate);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey.shade700,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Select your date",
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        await saveProfile();

                        final updatedProfile = {
                          'firstName': firstName.text,
                          'lastName': lastName.text,
                          'birthday': date,
                          'imageFile': imageFile,
                          'idImageFile': idImageFile,
                        };

                        Navigator.pop(context, updatedProfile);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 38, 9, 201),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      "Save",
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      "Cancel",
                      style: GoogleFonts.poppins(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLabel(String text) {
    return Container(
      alignment: Alignment.centerLeft,
      margin: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(
        text,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 16),
      ),
    );
  }

  Widget buildField({
    TextEditingController? controller,
    required String hint,
    bool enabled = true,
    String? Function(String?)? validator,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: Colors.grey[300],
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
        ),
        style: GoogleFonts.poppins(),
      ),
    );
  }
}
