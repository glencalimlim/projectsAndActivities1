import 'dart:io';

void main(){
  
 // -->Arrow function sample
// List<String> input = [];
// String enter = "";
// while (true) {
//   print("enter name:");
// enter = stdin.readLineSync()!;

//   if(enter == "stop") break;
//   input.add(enter);
// }


// print(input.where((e) => e.startsWith("a") || e.startsWith("e")|| e.startsWith("i")|| e.startsWith("o")|| e.startsWith("u")).toList());






  
//combining List
// List first = [1,2,3];
// List sec = [4,5,6];
// List combined = [...first , ...sec] //...spread operator
// print(combined);

//->map
// List<int> numbers = [1,2,3,4,5];
// List newNum = numbers.map((e) => e*2).toList();
// print(newNum);
//<----------


  //---------->
//   List<int> numbers = [];
//   while(true){
//     print("enter numbers:");
//     int num = int.parse(stdin.readLineSync()!);
   
//       if(num == 0){
//         break;
//       }
//       numbers.add(num);
//   }

  
//   print("enter number to remove");
//   int removeVal = int.parse(stdin.readLineSync()!);
//   numbers.removeWhere((e){
//     return e == removeVal;
    
//   });
// print(numbers);
  //<----------

  //collections
  //--> List fixedNames = List.filled(10, "Glen", growable: true);
// --> List names = ['glen', true, 03];
// for (var i = 0; i < names.length; i++) {
  
// }


  //  List<String> names = ["glen","paul","pol"];
  //  var name = "i love mad";
  //  var nameList = name.split('');
  //   print(nameList.reversed.join(' '));
  //   print(names.reversed);

   //-->while
  // while(true){
  //   stdout.write("enter name:");
  //   String input = stdin.readLineSync()!;
  //   if (input == "stop") 
  //     break;
  //   names.add(input);
  // }
  // print(names);


  //-->do while
  // do {
  //   stdout.write("enter name:");
  //    input = stdin.readLineSync()!;
  //     names.add(input);
  //   ;
  // } while (input != "stop");
  //   names.remove("stop");
  //   print(names);

 
}