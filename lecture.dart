
import 'dart:io';
//positional
// void adder(int a, int b){
//   print(a + b);
// }
//named
// void multiplier({int a = 0 , required  b}){
// print(a);
// print(b);
// }

bool lettr( String phrase ,[ String char = ' ']){
  for(int i = 0; i<phrase.length; i++){
    if(phrase == char){
      return true;
    }
  }
return false;
}
void main(){
  //create a program that will accept a phrases
  //and count how words there are (assump: 1 space in between)
//answer
  // String pharse =  stdin.readLineSync()!;
  // final splitted = pharse.split(" ");
  // print(splitted.length);


  //adder(4, 6);

  String phrase = "i love mobile app dev";
  String char = 'i';
  print(lettr( phrase,  char));
}