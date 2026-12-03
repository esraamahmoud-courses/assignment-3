import 'dart:io';
import 'utilites.dart';

void main(){

  /* Modify the above function in the previous problem to be CountGeneral
     which takes the array as a parameter and counts occurrences of every
     number in the array and prints i */

  List<int> numbers = getIntArrayFromUser(); // from utilites file
  print(numbers);
  getCountGeneral(numbers);

}

// Function to get Distinct Numbers of array
List<int> getDistinctNumbers(List<int> numbers){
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
  return distinctArray;
}

// Function to count occurrences of every number in the array and print it
void getCountGeneral(List<int> numbers) {
  List<int> countedNumbers = getDistinctNumbers(numbers);
  for (int counted in countedNumbers) {
    int count = 0;
    for (int num in numbers) {
      if (num == counted) {
        count++;
      }
    }

    print("$counted -> $count");
  }
}

