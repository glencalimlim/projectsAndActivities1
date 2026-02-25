import 'package:flutter/material.dart';
import 'package:last_lab_quiz/db_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String,dynamic>> itemList = [];
  var item = TextEditingController();

  @override
  void initState() {
    super.initState();
   
  }


  Future<void> load() async{
    var data = await DbHelper().getUser();
    if(!mounted) return;

    setState(() {
      itemList = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("LAB QUIZ"),
        
      ),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: item,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(onPressed: ()async{
                  await DbHelper().insertData(item.text);
                     await load();
              }, icon: Icon(Icons.add))
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: itemList.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title:Text("${itemList[index]['item']}"),
                  trailing: IconButton(onPressed: ()async{
                    int id = itemList[index]['id'];
                    await DbHelper().delete(id);
                    
                  }, icon: Icon(Icons.delete)),
                  
                );
              },
            ),
          ),
         
        ],
      ),
    );
  }

 
}