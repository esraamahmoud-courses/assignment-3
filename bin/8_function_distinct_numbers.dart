import 'dart:io';
import 'utilites.dart';

void main(){

  /* Write a function getDistinctNumbers that takes an array of numbers as a
    parameter. The function should display the number of distinct numbers and
    the distinct numbers separated by exactly one space (i.e., if a number
    appears multiple times, it is displayed only once). */

  List<int> numbers = getIntArrayFromUser(); // from utilites file
  print(numbers);
  getDistinctNumbers(numbers);

}

// Function to get Distinct Numbers of array
void getDistinctNumbers(List<int> numbers){
  List<int> distinctArray = [];
  for(int number in numbers){
    bool isFound = false;
    for(int distinct in distinctArray){
      if(number == distinct){
        isFound = true;
        break;
      }
    }
    if(isFound == false){
      distinctArray.add(number);
    }
  }
  print("The number of distinct number is ${distinctArray.length}");
  stdout.write("The distinct numbers are: ");
  for(int distinct in distinctArray){
    stdout.write("$distinct ");
  }
}