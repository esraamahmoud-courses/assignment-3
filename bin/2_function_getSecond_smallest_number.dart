import 'dart:io';
import 'utilites.dart';

void main(){
  /* Write a function getSecondSmallest that takes an array as a parameter and
    returns the second smallest element in the array. */

  List<double> numbers = getArrayFromUser(); // from utilites file
  print(numbers);
  print(getSecondSmallest(numbers));

}

// Function to get SecondSmallest number of list (using previous getMin function)
double getSecondSmallest(List<double> numbers){
  double small = getMin(numbers); // from utilites file
  double secondSmallest = numbers[0];
  numbers.forEach((number) {
    if(number < secondSmallest && number != small ){
      secondSmallest = number;
    }
  });

  return secondSmallest;
}
