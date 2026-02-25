import 'dart:io';
import 'dart:math';
void main(){
  /*q1
  var allNumber = [];
  while (true) {
    stdout.write("enter number:");
    int number = int.parse(stdin.readLineSync()!);

    if (number == 0 ) break;
    allNumber.add(number);
  }
  print(allNumber);
  print(allNumber.toSet());
*/
/*q2
Map<String,String> studentGrade = {} ;
  for (var i = 0; i < 5; i++) {//loop 5 times
    stdout.write("enter name and grade:");
    var input = stdin.readLineSync()!;           //user input
    List<String> splitted = input.split(" ");    //store in list and split it " " space

    if (splitted.length == 2) {                  //using condition if the splitted is equal in 2 it will accept
      var name = splitted.first;                 //the fist or index 1 or the name store here in var name
      var grade = splitted.last;                 //and the index 2 or the grade store in var grade
      studentGrade[name] = grade;                //storing in map in map need a key and the value... the name is the key and the grade is the value
    }
    else{
      print("error");
    }
  }
    stdout.write("enter the name you want to search:");
    var search = stdin.readLineSync()!;          //search for the name and display the grade

  if (studentGrade.containsKey(search)) {        //check if the search is existing in set
    print(studentGrade[search]);                 //printing the grade.
  }
  */

  /*q3
  List<String> sentence = [];
  stdout.write("enter a sentence: ");
  var input = stdin.readLineSync()!.split(" ");
  sentence.addAll(input);
print(sentence.where((e) => e.startsWith("a") || e.startsWith("e") || e.startsWith("i") || e.startsWith("o") || e.startsWith("u")).toSet());
*/

/*
int? low; 
int? high; 
  int number;
  while(true){
    stdout.write("enter a series of number: ");
   number = int.parse(stdin.readLineSync()!);

    if (number == 0) {
       break;
     }
     if (low == null || high == null) {
       high = number;
       low = number;
     }
     else{
     if (number > high) {
       high = number;
     }
     if(number < low){
      low = number;
     }
  }
  }
  print("the low is $low");
  print("the high is $high");
*/
/*
//allow the user to input a number of student
//input name and grade
//ask the name to search and display the grade
Map<String,int> nameAndGrade = {};
  stdout.write("enter number of student: ");
  var student = int.parse(stdin.readLineSync()!);

  for (var i = 0; i < student; i++) {
    stdout.write("enter name and grade: ");
    var nameNGrade = stdin.readLineSync()!;

    var splitted = nameNGrade.split(" ");
    if (splitted.length == 2) {
     var name = splitted[0];
    var grade = int.parse(splitted[1]);

    nameAndGrade[name] = grade; 
    }
  }
  while (true) {
    stdout.write("enter the name you want to see the grade: ");
    var search = stdin.readLineSync()!;

      if(nameAndGrade.containsKey(search)){
        print(nameAndGrade[search]);
      }
      else{
        break;
      }

  }
*/   

/*
 int? high;
      int? low;
      int input;
      int sum = 0;
      int count = 0;
      while (true) {
        stdout.write("enter number: ");
         input = int.parse(stdin.readLineSync()!);
          
        if (input == 0) {
          break;
        }
        
        if (high == null || low == null) {
          high = input;
          low = input;
        }

        if (input > high) {
          high = input;
        }
        if (input < low) {
          low = input;
        }
        sum += input;
        count++;

      }
    double average = sum / count;
      print(high);
      print(low);
      print(average);
  */
  /*
  List storedNames = [];
    while (true) {
      stdout.write("names: ");
      var names = stdin.readLineSync()!;
      if (names == "stop") {
        break;
      }
      storedNames.add(names);

    }
    storedNames.sort();
    
    print(storedNames.toString().toUpperCase());
  */

  
  List sentence = [];
  int count = 0;
  stdout.write("enter sentece: ");
  var input = stdin.readLineSync()!.split(" ");
    sentence.addAll(input);
for (var i = 0; i < sentence.length; i++) {
    count++;
}
String long = sentence[0];
for (var i = 0; i < sentence.length; i++) {
  if (sentence.length > long.length) {
    long = sentence[i];
  }
}
print(long);
print(count);
    
}