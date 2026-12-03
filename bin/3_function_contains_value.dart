import 'dart:io';
import 'utilites.dart';

void main(){

  /* Write a function containsValue that takes an array and a target value as
    parameters. The function should check if the array contains the specific
    value; if it is in the array print "Yes", if it's not print "No" */

  List<double> numbers = getArrayFromUser(); // from utilites file
  print(numbers);
  print("Enter any Number to check if exist or not!");
  double target = double.tryParse(stdin.readLineSync()!) ?? 0;
  print(containsValue(numbers , target));

}

// Function to check if the array contains the specific value or not
String containsValue(List<double> numbers , double target){
  String result = "No";
  for(int i = 0; i < numbers.length; i++){
    if(target == numbers[i]){
      result = "Yes";
      break;
    }
  }
  return result;
}