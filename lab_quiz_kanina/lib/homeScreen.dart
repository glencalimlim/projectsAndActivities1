import 'package:flutter/material.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  var isClick = true;
  
  var item = ["item1","item2","item3","item4","item5"];
  var col = [
    Colors.red,Colors.green,Colors.red,Colors.green,Colors.red
  ];
  Color colName = Colors.white;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(
        children: [
          ElevatedButton(onPressed: switchBtn, child:Text("Switch"),),
          Expanded(
            child: 
            isClick ? grid(item: item) : listV(),
          ),
        ],
      )),
    );
  }

  ListView listV() {
    return ListView.builder(
            itemCount: item.length,
            itemBuilder: (BuildContext context, int index) {
              return Card(
                color: col[index],
                child: Text(item[index]),
              );
            },
          );
  }

  void switchBtn() {
    setState(() {
      isClick =   !isClick;
      
    });
  }
}

class grid extends StatelessWidget {
  const grid({
    super.key,
    required this.item,
  });

  final List<String> item;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    
        crossAxisCount: 2,
      ),
      itemCount: item.length,
      itemBuilder: (BuildContext context, int index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            color: index > 1 && index < 4 ? Colors.green : Colors.red,
            child: Text(item[index]),
          ),
        );
      },
    );
  }
}