import 'dart:io';

void main(){
  String words = "";
  String long = "";
  List<String> allWords = [];
  while (true) {
    stdout.write("enter words:");
    words = stdin.readLineSync()!;

    if (words == "stop") {
      break;
    }
    allWords.add(words);
  }
  for (var i = 0; i < allWords.length; i++) {
    if(allWords[i].length > long.length)
    long = allWords[i];
  }
    print(long);
}