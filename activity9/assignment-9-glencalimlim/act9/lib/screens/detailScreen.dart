
import 'package:act9/model/details.dart';
import 'package:flutter/material.dart';
class detailScreen extends StatelessWidget {
   detailScreen({super.key,required this.details});

  Function details;
   var name = TextEditingController();
   var lastName = TextEditingController();
   var phoneNumber = TextEditingController();
   var address = TextEditingController();
   var email =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add'),
        backgroundColor: Colors.deepOrangeAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(
                label: Text("First Name"),
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 10,
            ),
             TextField(
              controller: lastName,
              decoration: InputDecoration(
                label: Text("Last Name"),
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 10,
            ),
             TextField(
              controller: phoneNumber,
              decoration: InputDecoration(
                label: Text("Phone Number"),
                border: OutlineInputBorder()
              ),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(
              height: 10,
            ),
             TextField(
              controller: address,
              decoration: InputDecoration(
                label: Text("Address"),
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(
              height: 10,
            ),
             TextField(
              controller: email,
              decoration: InputDecoration(
                label: Text("Email"),
                border: OutlineInputBorder()
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(onPressed: (){
                    details(Details(name.text, lastName.text, phoneNumber.text, address.text, email.text));
                    Navigator.of(context).pop();
                  }, child: Text("Add Contact"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrangeAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(0)
                      ),
                      ),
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