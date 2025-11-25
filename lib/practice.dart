
import 'dart:io';

void main(){
  print('welcome to dart!');
  stdout.write('enter your name:');
var name = stdin.readLineSync();
print('welcome $name,in the dart');
  //declearation of variable
//int? a;  For getting null variable
  int a;
a = 5;
print(a);
BigInt b;
b = BigInt.parse('565664665665364');
print(b);
num percentage = 99.67;
bool islogin = false;
//var section
//section = "D"; //string
//sction = 67; //integer
  //section = false; //boolean
var myc = myclass(); //function call
 myc.printname();
 print(myc.Add(5,6));
 print(myc.Add(300,400));
}
class myclass {
  void printname() {
    //Declaration
    print('AGNISH SAWANT'); //Defination
  }

  int Add(int no1, int no2){

    int sum = no1+no2;
    return sum;
  }
}