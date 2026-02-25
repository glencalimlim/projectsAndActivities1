import 'dart:io';

void main(){
  String words = "";
  stdout.write("enter words: ");
  words = stdin.readLineSync()!;
  print(words.split("").reversed.join().toString());
}