import 'package:act9/model/details.dart';
import 'package:flutter/material.dart';

class Infoscreen extends StatelessWidget {
   Infoscreen({super.key,required this.contactInfo});
    final Details contactInfo;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         title: Text('Contact Details'),
        backgroundColor: Colors.deepOrangeAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              readOnly: true,
                controller: TextEditingController(text: contactInfo.name),
                decoration: InputDecoration(
                  label: Text("First Name"),
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(
                height: 10,
              ),
               TextField(
                readOnly: true,
                controller: TextEditingController(text: contactInfo.lastName),
                decoration: InputDecoration(
                  label: Text("Last Name"),
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(
                height: 10,
              ),
               TextField(
                readOnly: true,
                controller: TextEditingController(text: contactInfo.phoneNumber),
                decoration: InputDecoration(
                  label: Text("Phone Number"),
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(
                height: 10,
              ),
               TextField(
                readOnly: true,
                controller: TextEditingController(text: contactInfo.address),
                decoration: InputDecoration(
                  label: Text("Address"),
                  border: OutlineInputBorder()
                ),
              ),
              SizedBox(
                height: 10,
              ),
               TextField(
                readOnly: true,
                controller: TextEditingController(text: contactInfo.email),
                decoration: InputDecoration(
                  label: Text("Email"),
                  border: OutlineInputBorder()
                ),
              ),
          ],
        ),
      ),
    );
  }
}