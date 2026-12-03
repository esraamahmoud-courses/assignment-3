import 'dart:io';
import 'utilites.dart';

void main(){

  /* Write a function reverseArray that takes an array of integers as a
    parameter and displays them in the reverse of the order in which they were
    passed. */

  List<int> numbers = getIntArrayFromUser(); // from utilites file
  print(numbers);
  reverseArray(numbers);

}

// Function to reverse array
void reverseArray(List<int> numbers){
  int reverseNumber = 0;
  for(int i = numbers.length - 1; i >= 0; i--){
    reverseNumber = numbers[i];
    stdout.write("$reverseNumber ");
  }
}