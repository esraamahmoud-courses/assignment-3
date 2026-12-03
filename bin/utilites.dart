import 'dart:io';

// Function to get double array from user
List<double> getArrayFromUser(){
  print("Enter Count of Number you want?");
  int count = int.tryParse(stdin.readLineSync()!) ?? 0;
  print("Enter $count Numbers");
  List<double> array = [];
  double number;
  for(int i = 0; i < count; i++){
    number = double.tryParse(stdin.readLineSync()!) ?? 0;
    array.add(number);
  }
  return array;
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

// Function to get double grades array from user
List<double> getScoresArrayFromUser(){
  print("Enter Count of Score you want?");
  int count = int.tryParse(stdin.readLineSync()!) ?? 0;
  print("Enter $count Scores");
  List<double> array = [];
  double score;
  for(int i = 0; i < count; i++){
    score = double.tryParse(stdin.readLineSync()!) ?? 0;
    array.add(score);
  }
  return array;
}

// Function to get double grades array from user
List<int> getIntArrayFromUser(){
  print("Enter Count of Number you want?");
  int count = int.tryParse(stdin.readLineSync()!) ?? 0;
  print("Enter $count Numbers");
  List<int> array = [];
  int number;
  for(int i = 0; i < count; i++){
    number = int.tryParse(stdin.readLineSync()!) ?? 0;
    array.add(number);
  }
  return array;
}