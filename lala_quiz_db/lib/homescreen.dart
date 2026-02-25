import 'package:flutter/material.dart';
import 'package:lala_quiz_db/helper/db_helper.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  var nameCntrl = TextEditingController();
  var lastnameCntrl = TextEditingController();
  List<Map<String,dynamic>> users = [];
  int? selectId;

  @override
  void initState() {
   super.initState();
   load();
  }

  void load() async{
    final data = await DbHelper().getUsers();
    setState(() {
      users = data;
    });
  }

  void insert() async{
    await DbHelper().insertUsers(nameCntrl.text, lastnameCntrl.text);
    setState(() {
      users.add({
      'name':nameCntrl.text,
      'lastname':lastnameCntrl.text
    });
    nameCntrl.clear();
    lastnameCntrl.clear();
    });
    
    
  }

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
                  Expanded(
                    child: TextField(
                      controller: nameCntrl,
                      decoration: InputDecoration(
                        border: OutlineInputBorder()
                      ),
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: lastnameCntrl,
                      decoration: InputDecoration(
                        border: OutlineInputBorder()
                      ),
                    ),
                  ),
                  ElevatedButton(onPressed: insert, child: Text("add"),),
                ],
              ),
             Expanded(
               child: ListView.builder(
                 itemCount: users.length,
                 itemBuilder: (BuildContext context, int index) {
                   return Card(
                     child: ListTile(
                      title: Text('${users[index]['name']} ${users[index]['lastname']}'),
                      trailing: IconButton(onPressed: (){}, icon: Icon(Icons.delete)),
                     ),
                   );
                 },
               ),
             ),
            ],
          ),
        )
        ),
    );
  }
}