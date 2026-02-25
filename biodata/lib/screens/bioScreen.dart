import 'package:biodata/screens/details.dart';
import 'package:flutter/material.dart';

class Bioscreen extends StatefulWidget {
  const Bioscreen({super.key});

  @override
  State<Bioscreen> createState() => _BioscreenState();
}

class _BioscreenState extends State<Bioscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Bio",style: TextStyle(color: Colors.white),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            SizedBox(
              height: 40,
            ),
            Center(
              child: CircleAvatar(
                radius: 95,
                backgroundImage: AssetImage("assets/images/glen.jpeg"),
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (_)=>detailsScreen()));
            }, child: Text("View Detail",style: TextStyle(color: Colors.white),),
            style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(Colors.orangeAccent)),
            )
          ],
        ),
      ),
    );
  }
}