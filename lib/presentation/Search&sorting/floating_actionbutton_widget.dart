
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test_/core/colors.dart';
import 'package:flutter_test_/core/constants.dart';
import 'package:flutter_test_/hive/floating_hive.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';

class AddUserDialog extends StatefulWidget {
  AddUserDialog({super.key});

  @override
  State<AddUserDialog> createState() => _AddUserDialogState();
}

class _AddUserDialogState extends State<AddUserDialog> {
  final nameController = TextEditingController();

  final ageController = TextEditingController();

  String? selectedImagePath;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImagePath = image.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
        
          children: [
            const Text(
              "Add A New User",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            kheight,

          Stack(
  alignment: Alignment.bottomCenter,
  children: [
    CircleAvatar(
      radius: 45,
      backgroundImage: selectedImagePath != null
          ? FileImage(File(selectedImagePath!))
          : null,
      backgroundColor: liteblue,
      child: selectedImagePath == null
          ? const Icon(Icons.person, size: 50, color: Colors.white)
          : null,
    ),
    GestureDetector(
      onTap: pickImage,
      child: CircleAvatar(
        radius: 16,
        backgroundColor: Colors.black54,
        child: const Icon(Icons.camera_alt, size: 16, color: Colors.white),
      ),
    )
  ],
),


            kheight,

        
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            kheight,

          
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Age",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            kheight,
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                ),
                kwidth,
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: liteblue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                   onPressed: () async {
  final name = nameController.text;
  final age = int.tryParse(ageController.text) ?? 0;

  if (name.isNotEmpty && age > 0) {
    final userBox = Hive.box<FloatingHive>('users');

    await userBox.add(
      FloatingHive(
        name: name,
        age: age,
        imagePath: selectedImagePath,
      ),
    );

    Navigator.pop(context);
  }
},


                    child: const Text("Save",style: TextStyle(color: kwite),),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
