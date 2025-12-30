import 'package:flutter/material.dart';

class FilterScreen extends StatelessWidget {
  final String selected;
  const FilterScreen({super.key, required this.selected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Filter Options",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            RadioListTile<String>(
              value: 'all',
              groupValue: selected,
              title: const Text("All"),
              onChanged: (val) => Navigator.pop(context, val),
            ),
            RadioListTile<String>(
              value: 'elder',
              groupValue: selected,
              title: const Text("Age: Elder "),
              onChanged: (val) => Navigator.pop(context, val),
            ),
            RadioListTile<String>(
              value: 'younger',
              groupValue: selected,
              title: const Text("Age: Younger "),
              onChanged: (val) => Navigator.pop(context, val),
            ),
          ],
        ),
      ),
    );
  }
}