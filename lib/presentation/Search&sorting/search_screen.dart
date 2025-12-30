import 'package:flutter/material.dart';
import 'package:flutter_test_/core/colors.dart';
import 'package:flutter_test_/core/constants.dart';
import 'package:flutter_test_/hive/floating_hive.dart';
import 'package:flutter_test_/presentation/Search&sorting/filter_screen.dart';
import 'package:flutter_test_/presentation/Search&sorting/floating_actionbutton_widget.dart';
import 'package:flutter_test_/presentation/Search&sorting/search_widget.dart';
import 'package:flutter_test_/presentation/Search&sorting/seprate_container_widget.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String searchText = '';
  String selectedFilter = 'all';

  void _openFilter() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => FilterScreen(selected: selectedFilter),
    );

    if (result != null) {
      setState(() {
        selectedFilter = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<FloatingHive>('users');

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: kblack,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.location_on, color: kwite, size: 18),
              SizedBox(width: 6),
              Text('Nilambur', style: TextStyle(color: kwite, fontSize: 14)),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          shape: const CircleBorder(),
          backgroundColor: kblack,
          child: const Icon(Icons.add, color: kwite),
          onPressed: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => AddUserDialog(),
            );
          },
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              kheight,
              Row(
                children: [
                  Expanded(
                    child: Search_widget(
                      onChanged: (value) {
                        setState(() {
                          searchText = value.toLowerCase();
                        });
                      },
                    ),
                  ),
                  kwidth,
                  GestureDetector(
                    onTap: _openFilter,
                    child: Container(
                      height: 30,
                      width: 30,
                      decoration: BoxDecoration(
                        color: kblack,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.filter_list, color: kwite),
                    ),
                  ),
                ],
              ),
              kheight,
              const Text(
                "Users List",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
              kheight,
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: box.listenable(),
                  builder: (context, Box<FloatingHive> box, _) {
                    final users = box.values.toList();

                    // Search filter
                    var filteredUsers = users.where((user) {
                      final nameMatch = user.name.toLowerCase().contains(searchText);
                      final ageMatch = user.age.toString().contains(searchText);
                      return nameMatch || ageMatch;
                    }).toList();

                    // Age filter
                    if (selectedFilter == 'elder') {
                      filteredUsers =
                          filteredUsers.where((u) => u.age > 30).toList();
                    } else if (selectedFilter == 'younger') {
                      filteredUsers =
                          filteredUsers.where((u) => u.age <= 30).toList();
                    }

                    if (filteredUsers.isEmpty) {
                      return const Center(child: Text("No users found"));
                    }

                    return ListView.separated(
                      itemCount: filteredUsers.length,
                      separatorBuilder: (_, __) => kheight,
                      itemBuilder: (context, index) {
                        return SeprateContainerWidget(
                          user: filteredUsers[index],
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}