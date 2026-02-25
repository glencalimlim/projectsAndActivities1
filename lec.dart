import 'dart:io';
import 'dart:math' as math;

void main(){
  math.Random random = math.Random();
  int generated = (1+random.nextInt(10));
  int? input;
  
  for(int i = 0; i<3; i++){
  print("Guess the Random Number");
  input = int.parse(stdin.readLineSync()!);
  
  }
  if(input == generated){
    print("Congrats Kupal!");
  }
  else{
    print("Mali Haupp!");
  }

  print("$generated yun tangaa mali ka");

}