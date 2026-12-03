import 'dart:io';
import 'utilites.dart';

void main(){

  /* Write the function SelectionSort that takes an array as a parameter
    and sorts it. Hint: search about selection sort and implement it */

  List<int> numbers = getIntArrayFromUser(); // from utilites file
  print(numbers);
  print(getSelectionSort(numbers));
}

// Function Selection Sort
List<int> getSelectionSort(List<int> numbers){
  for(int i = 0; i < numbers.length -1; i++){
    int smallIndex = i;
    for(int j = i + 1; j < numbers.length; j++){
      if(numbers[j] < numbers[smallIndex]){
        smallIndex = j;
      }
    }
    int temp = numbers[smallIndex];
    numbers[smallIndex] = numbers[i];
    numbers[i] = temp;
  }
return numbers;
}



