import 'dart:io';
import 'dart:math';

void main(){

var rand = Random();
// bool playing = true;
int? player;

print("enter 'roll' to start the game and 'stop' for end the game");

for(int i = 0; i<2; i++){
  String input = stdin.readLineSync()!.toLowerCase();
  if(input == "roll"){
     int dice1 = rand.nextInt(6) + 1;
     int dice2 = rand.nextInt(6) + 1;
     int total = dice1 + dice2 ;
      player = total;
    

}
 print(player);
// while(playing){
//   String input = stdin.readLineSync()!.toLowerCase();
//   if(input == "roll"){
//     int dice1 = rand.nextInt(6) + 1;
//     int dice2 = rand.nextInt(6) + 1;
//     int total = dice1 + dice2 ; 
//       print("your dice is $dice1 and $dice2 total of $total");

//      if(total == 7 || total == 11){
//         print("Congrats kupal!");
//      }
//     else if(total == 2 || total == 3 || total == 12){
//       print("talo ka kupal");
//     }
//     } 
//     else if(input == "quit"){
//       playing = false;
//     }

//     }
  
}
}