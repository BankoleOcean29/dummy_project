import 'package:dummy_project/database_helper.dart';
import 'package:dummy_project/person.dart';
import 'package:dummy_project/savedList.dart';
import 'package:flutter/material.dart';

class SaveDetails extends StatefulWidget {
  const SaveDetails({super.key});

  @override
  State<SaveDetails> createState() => _SaveDetailsState();
}

class _SaveDetailsState extends State<SaveDetails> {
  bool _isPasswordVisible = false;

  TextEditingController nameController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  final db = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Color(0xffE1F5FE),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 80.0, left: 40, right: 30),
                child: TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hintText: "Type in your name",
                    labelText: "Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.only(left: 40, right: 30),
                child: TextFormField(
                  controller: passwordController,
                  decoration: InputDecoration(
                    hintText: "Type in your password",
                    labelText: "Password",
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible =
                              !_isPasswordVisible; // Toggle state
                        });
                      },
                    ),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  obscureText: !_isPasswordVisible,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "You need to type in a password";
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 60,
                width: 95,
                child: ElevatedButton(
                  onPressed: () async {
                    final person = Person(
                      name: nameController.text,
                      password: passwordController.text,
                    );
                    await db.insertPerson(person);
                    nameController.clear();
                    passwordController.clear();
                  },
                  child: Text('Save', style: TextStyle(fontSize: 17)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 300.0, left: 230),
                child: SizedBox(
                  height: 80,
                  width: 70,
                  child: FloatingActionButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => SavedList()),
                      );
                    },
                    child: Icon(Icons.library_books_sharp),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
