import 'package:flutter/material.dart';
import 'package:midterm_project/screens/shopping_item.dart';

class appScreen extends StatefulWidget {
   appScreen({super.key});

  @override
  State<appScreen> createState() => _appScreenState();
}

class _appScreenState extends State<appScreen> {

   List<ShoppingItem> shoppingList = [];
   var itemCntrl = TextEditingController();
   bool checkLahat = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          onPressed: toogleCheck, 
          icon: 
          Icon(Icons.check_circle_outline,color: Colors.white),),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Shopping List",style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(onPressed: removeCheck, icon: Icon(Icons.cleaning_services))
          )
        ],
      ),
      
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: const[BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(2, 2),
                )]
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: itemCntrl,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            label: Text("Item"),
                          ),
                        ),
                      ),
                      SizedBox(height: 25),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                    TextButton(onPressed: addItem, child: Text("add"))
                  ],),
                ],
              ),
            ),
          ),
         Expanded(
          child: ListView.builder(
            itemCount: shoppingList.length,
            itemBuilder: (BuildContext context, int index) {
              final item = shoppingList[index];
              return ListTile(
                title: Card(child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(item.item,style: TextStyle(
                        fontSize: 19,
                        decoration: item.isCheck ? TextDecoration.lineThrough : TextDecoration.none,
                      ),),
                      IconButton(onPressed: (){
                        setState(() {
                          item.isCheck = !item.isCheck;
                        });
                      },  icon: item.isCheck ? Icon(Icons.check_box) : Icon(Icons.check_box_outline_blank))
                    ],
                  ),
                )),
              );
            },
          ),
          ),
        ],
      ),
    );
  }

  void addItem() {
    var ctrlItem = itemCntrl;
    var itemList = ShoppingItem(item: ctrlItem.text);
    setState(() {
      shoppingList.add(itemList);
    });
  }

  

  void toogleCheck() {
    setState(() {
      checkLahat = !checkLahat;
    for (var item in shoppingList) {
      item.isCheck = !checkLahat;
    }
    });
    
  }

  void removeCheck() {
    setState(() {
      
     shoppingList = shoppingList.where((item) => !item.isCheck).toList(); 
    
    });
  }
}