import 'package:flutter/material.dart';
import 'package:singko_review/global.dart';
import 'package:singko_review/list.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});
    
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: TextField(
                    controller: itemName,
                  )),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      item.add(itemName.text);
                    });
                    
                  }, child:Text("add"))
                ],
              ),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: item.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(builder: (_)=>listScreen(name: item[index],)));
                      },
                      child: Container(
                        color: Colors.cyan,
                        child: Center(child: Text(item[index])),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}