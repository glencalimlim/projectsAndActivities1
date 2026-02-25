
import 'package:flutter/material.dart';
import 'package:nav/secondFile.dart';

void main(){
  runApp(MaterialApp(home: firstScreen(),));
}
class firstScreen extends StatefulWidget {
  const firstScreen({super.key});

  @override
  State<firstScreen> createState() => _firstScreenState();
}

class _firstScreenState extends State<firstScreen> {

  var subInput = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("practice pa ba to"),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.brown,
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: subInput,
                  decoration: InputDecoration(
                    label: Text("input your section"),
                    border: OutlineInputBorder()
                  ),
                ),
              ),
            ],
          ),
          ElevatedButton(onPressed: isClick, child: Text("NEXT"))
        ],
      ),
    );
  }

  void isClick() {
    setState(() {
      subInput.text == "" ? ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("No input"))) : Navigator.push(context, MaterialPageRoute(builder: (_)=>secondScreen()));  
    });
  }
}