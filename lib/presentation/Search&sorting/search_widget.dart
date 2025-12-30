
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Search_widget extends StatelessWidget {
   final Function(String) onChanged;
  const Search_widget({
    required this.onChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoTextField(
      placeholder: 'Search by name',
      onChanged: onChanged,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: Colors.grey,
          width: 1,
        ),
      ),
      prefix: const Padding(
        padding: EdgeInsets.only(left: 10),
        child: Icon(
          Icons.search,
          color: Colors.black45,
        ),
      ),
    );
  }
}
