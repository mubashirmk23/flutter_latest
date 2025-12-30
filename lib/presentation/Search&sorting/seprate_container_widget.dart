import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test_/hive/floating_hive.dart';

class SeprateContainerWidget extends StatelessWidget {
  final FloatingHive user;

  const SeprateContainerWidget({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: CircleAvatar(
          radius: 30,
          backgroundImage: user.imagePath != null
              ? FileImage(File(user.imagePath!))
              : null,
          child: user.imagePath == null
              ? const Icon(Icons.person)
              : null,
        ),
        title: Text(user.name),
        subtitle: Text("Age: ${user.age}"),
      ),
    );
  }
}
