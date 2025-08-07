import 'package:dummy_project/person.dart';
import 'package:flutter/material.dart';

import 'database_helper.dart';

class SavedList extends StatefulWidget {
  const SavedList({super.key});

  @override
  @override
  State<SavedList> createState() => _SavedListState();

}

class _SavedListState extends State<SavedList> {
  final db = DatabaseHelper();
  List<Person> people = [];

  @override
  void initState() {
    super.initState();
    _loadPeople();
  }

  Future<void> _loadPeople() async {
    final data = await db.getPeople();
    setState(() => people = data);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: people.length,
          itemBuilder: (context, index) {
          final person = people[index];
          return ListTile(
            title: Text(person.name),
            subtitle: Text('Password: ${person.password}'),

          );
          }),


    );
  }




}