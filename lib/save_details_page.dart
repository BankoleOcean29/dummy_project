import 'package:dummy_project/person.dart';
import 'package:flutter/material.dart';

class SaveDetails extends StatefulWidget{
  const SaveDetails({super.key});

  @override
  State<SaveDetails> createState() => _SaveDetailsState();
}

class _SaveDetailsState extends State<SaveDetails> {

  bool _isPasswordVisible = false;

  Person person = Person(name: '', password: 0);


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Color(0xffE1F5FE),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 80.0, left: 40, right: 30),
            child: TextFormField(
              decoration: InputDecoration(
                hintText: "Type in your name",
                labelText: "Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12)
                )
              ),


            ),
          ),
          SizedBox(height: 30,),
          Padding(
            padding: const EdgeInsets.only(left: 40, right: 30),
            child: TextFormField(
              decoration: InputDecoration(
                  hintText: "Type in your password",
                  labelText: "Password",
                  suffixIcon: IconButton( icon: Icon(
                        _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                      ),
                    onPressed: (){
                      setState(() {
                        _isPasswordVisible = !_isPasswordVisible; // Toggle state
                      });
                    },
                  ),

                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)
                  )
              ),
              obscureText: _isPasswordVisible,
              validator: (value) {
                if (value == null || value.isEmpty){
                  return "You need to type in a password";
                }
                if (value.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },

            ),
          ),
          SizedBox(height: 20,),
          SizedBox(
            height: 60,
            width: 95,
            child: ElevatedButton(
                onPressed: (){},
                child: Text('Save', style: TextStyle(fontSize: 17),)),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 300.0, left: 230),
            child: SizedBox(
              height: 80,
              width: 70,
              child: FloatingActionButton(onPressed: (){},
              child: Icon(Icons.library_books_sharp)),
            ),
          )
        ],
      ),
    );
  }



}