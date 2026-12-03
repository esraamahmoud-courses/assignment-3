import 'dart:io';
import 'utilites.dart';

void main(){
  /* Write a function getMin that takes an array as a parameter for the
    function and returns the minimum value of the array. */

  List<double> numbers = getArrayFromUser(); // from utilites file
  print(numbers);
  print(getMin(numbers));

}

// Function to get min number of list
double getMin(List<double> numbers){
  double min = numbers[0];
  numbers.forEach((number) {
    if(number < min){
      min = number;
    }
  });
  return min;
}
