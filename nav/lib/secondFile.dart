import 'package:flutter/material.dart';

class secondScreen extends StatefulWidget {
   secondScreen({super.key});

  @override
  State<secondScreen> createState() => _secondScreenState();
}

class _secondScreenState extends State<secondScreen> {

    var fname = TextEditingController();
    var lname = TextEditingController();
    var output = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: fname,
                      decoration: InputDecoration(
                        label: Text("first name"),
                        border: OutlineInputBorder()
                      ),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(
                    child: TextField(
                      controller: lname,
                      decoration: InputDecoration(
                        label: Text("last name"),
                        border: OutlineInputBorder()
                      ),
                    ),
                  ),
                  ElevatedButton(onPressed: CombineName, child: Text("add"))
                ],
              ),
            ),
            Text(output)
          ],
        ),
      ),
    );
  }

  void CombineName() {
    setState(() {
      String name = fname.text.trim();
    String last = lname.text.trim();

    name = "${name[0].toUpperCase()}${name.substring(1).toLowerCase()}";
    last = "${last[0].toUpperCase()}${last.substring(1).toLowerCase()}";

    output = "$name $last";
    });
  }
}