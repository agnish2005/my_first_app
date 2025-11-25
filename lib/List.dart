main(){
var listnames = [10,20,30,40];
listnames.add(50);
print('$listnames');

var names = [];
//names.add(70);
  names.add("Raman");
  names.addAll(listnames);
  names.insert(2, 1000);
print('$names');
var number = [];
  number.add("Agnish");
  number.add("Akash");
  number.add("Akshay");
  number.add("Ashish");
  number[3] = "Aashish";
  //number.removeLast();   For removing last element
  //number.removeAt(2);   for removing specific element by help of index no
  print('$number');
  number.replaceRange(0, 2,["Anuj","Akanksha","Amit"]);
  //number.remove("Anuj");  for removing specific element
  //number.removeRange(0, 2);  for removing elements with the help of range
  print('$number');
}