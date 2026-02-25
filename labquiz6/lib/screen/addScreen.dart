import 'package:flutter/material.dart';
import 'package:labquiz6/model/studentModel.dart';

class Addscreen extends StatefulWidget {
   Addscreen({super.key,required this.studentAddToList});
    Function studentAddToList;

  @override
  State<Addscreen> createState() => _AddscreenState();
}

class _AddscreenState extends State<Addscreen> {

      var name = TextEditingController();
      var lastName = TextEditingController();
      var age = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.white,
        title: Text("ADD DATA"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
           TextField(
            controller: name,
            decoration: InputDecoration(
              label: Text("name"),
              border: OutlineInputBorder()
            ),
           ),
           TextField(
            controller: lastName,
            decoration: InputDecoration(
              label: Text("last name"),
              border: OutlineInputBorder()
            ),
           ),
           TextField(
            controller: age,
            decoration: InputDecoration(
              label: Text("age"),
              border: OutlineInputBorder()
            ),
           ),
           ElevatedButton(onPressed: (){
            widget.studentAddToList(student(name.text, lastName.text, int.parse(age.text)));
           }, child: Text("add"))
          ],
        ),
      ),
    );
  }
}