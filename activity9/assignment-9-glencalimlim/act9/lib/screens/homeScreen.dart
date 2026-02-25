import 'package:act9/model/details.dart';
import 'package:act9/screens/detailScreen.dart';
import 'package:act9/screens/infoScreen.dart';
import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
   Homescreen({super.key});
  
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  List<Details> dataList = [];
  
  void addDetails(Details s){
    setState(() {
      dataList.add(s);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Contact Organizer'),
        backgroundColor: Colors.deepOrangeAccent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(onPressed: (){
            Navigator.of(context).push(MaterialPageRoute(builder: (_)=>detailScreen(details: addDetails,)));
          }, icon: Icon(Icons.add_box_rounded))
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: dataList.length,
              itemBuilder: (BuildContext context, int index) {
                final userDetails = dataList[index];
                
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text("${userDetails.name.substring(0,1).toUpperCase()}${userDetails.lastName.substring(0,1).toUpperCase()}"),
                    ),
                   title: Text("${userDetails.name} ${userDetails.lastName}",
                   style: TextStyle(fontWeight: FontWeight.bold),),
                   subtitle: Text("${userDetails.phoneNumber}"),
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_)=> Infoscreen(contactInfo: dataList[index],
                        ),
                        ),
                        );
                    },
                    onLongPress: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_)=> Infoscreen(contactInfo: dataList[index],
                        ),
                        ),
                        );
                    },
                   trailing: IconButton(onPressed: (){
                    showDialog(context: context, builder: (_){
                        return AlertDialog(
                          title: Text("Do you want to Delete?"),
                          actions: [
                            ElevatedButton(onPressed: (){
                              Navigator.of(context).pop();
                            }, child: Text("Cancel")),
                            ElevatedButton(onPressed: (){
                              setState(() {
                                dataList.removeAt(index);
                                Navigator.of(context).pop();
                              });
                              
                            }, child: Text("Yes")),
                          ],
                        );
                      });
                   }, icon: Icon(
                    color: Colors.red,
                    Icons.delete_forever_rounded)),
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