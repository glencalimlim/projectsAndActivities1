import 'package:flutter/material.dart';
import 'package:labquiz6/model/studentModel.dart';
import 'package:labquiz6/screen/addScreen.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  List<student> studentList = [];


  void addList(student s){
    studentList.add(s);
    setState(() {
      
    });
  }



void deleteItem(int index) async{
  bool? confirm = await showDialog(
    context: context, builder: (_){
      return AlertDialog(
        title: Text("Do you want to delete?"),
        actions: [
          ElevatedButton(onPressed: (){
            Navigator.pop(context,false);
          }, child: Text("cancel")),
          ElevatedButton(onPressed: (){
            Navigator.pop(context,true);
          }, child: Text("Yes"))
        ],
      );
    });

    if(confirm == true){
        final removeItem = studentList[index];
        final removeIndex = index;

           
      setState(() {
        studentList.removeAt(index);
      });

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("do u want to undo?"),action: SnackBarAction(label: "UNDO", onPressed: (){
          setState(() {
            
          studentList.insert(removeIndex, removeItem);
          });
        }),));
      
   
    }

    

}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("STUDENT"),
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (_)=> Addscreen(studentAddToList: addList,)));
          }, icon: Icon(Icons.add))
        ],
       ),
       body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: studentList.length,
              itemBuilder: (BuildContext context, int index) {
                final studentL = studentList[index];
                return Dismissible(
                  key: UniqueKey(),
                    confirmDismiss: (direction) async{
                      deleteItem(index);
                      return false;
                    },


                  child: Card(
                    child: ListTile(
                      key: Key(""),
                      title: Text("${studentL.name}"),
                      subtitle: Text("${studentL.lastName}"),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
       ),
    );
  }
}