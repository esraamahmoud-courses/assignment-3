import 'dart:io';
import 'utilites.dart';

void main(){

  /* Write a function CalculateEven that takes an array as a parameter for the
    function and calculate the sum of even numbers in the array. */

  List<double> numbers = getArrayFromUser(); // from utilites file
  print(numbers);
  print("The Sum of Its Even Numbers = ${calculateSumEvenNumbers(numbers)}");

}

// Function to calculate sum of even numbers
double calculateSumEvenNumbers(List<double> numbers){
  double sum = 0;
  numbers.forEach((number){
    if(number % 2 == 0){
      sum += number;
    }
  });
  return sum;
}