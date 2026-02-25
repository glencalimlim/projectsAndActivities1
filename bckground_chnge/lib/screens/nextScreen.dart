import 'package:flutter/material.dart';

class secondScreen extends StatefulWidget {
  const secondScreen({super.key});

  @override
  State<secondScreen> createState() => _secondScreenState();
}

class _secondScreenState extends State<secondScreen> {

  List<String> questions = [
    "Are You MAD?",
    "You Love MAD?",
    "MAD is Good?",
  ];
  List<bool> answers = [false,true,true];

  int indexCount = 0;
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child:
       Column(
        children: [
          Row(
            children: [
              Text(questions),
            ],
          ),
          SizedBox(height: 500,),
          Row(
            children: [
              Expanded(child: ElevatedButton(onPressed: (){}, child: Text('True'))),
              Expanded(child: ElevatedButton(onPressed: (){}, child: Text('False')))
            ],
          ),
        ],
      )),
    );
  }
}