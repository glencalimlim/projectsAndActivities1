import 'dart:io';


void main(){
  String names = "";
  List<String> allNames = [];
    while (true) {
      stdout.write("enter name: ");
      names = stdin.readLineSync()!;
      if (names == "stop") {
        break;
      } 
      allNames.add(names);
    }

    print(allNames.where((e) =>e.startsWith("a") || e.startsWith("e")|| e.startsWith("i")|| e.startsWith("o")|| e.startsWith("u")));

 
}