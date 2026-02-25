import 'dart:io';

void main(){
  stdout.write("enter a words: ");
  String input = stdin.readLineSync()!;

  if(input == input.split("").reversed.join("")){
    print("this is Palindrome1");
  }
  else{
    print("this is not palendrome!");
  }
}