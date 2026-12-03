import 'dart:io';
import 'utilites.dart';

void main(){

  /* Write a function assignGrades that takes an array of student scores as a
    parameter. The function should get the best score, and then assign and
    print grades based on the following scheme:
      Grade is A if score is >= best score - 10;
      Grade is B if score is >= best score - 20;
      Grade is C if score is >= best score - 30;
      Grade is D if score is >= best score - 40;
      Grade is F otherwise. */

  List<double> scores = getScoresArrayFromUser(); // from utilites file
  print(scores);
  print(getBestScore(scores));
  assignGrades(scores);

}

// Function to calculate the best score of grade
double getBestScore(List<double> scores){
  double bestScore = scores[0];
  scores.forEach((score){
    if(score > bestScore){
      bestScore = score;
    }
  });
  return bestScore;
}

// Function to assign grade and print it
void assignGrades(List<double> scores){
  double bestScore = getBestScore(scores);
  int order = 1;
  scores.forEach((score){
    if(score >= bestScore - 10){
      print("Student $order score is $score and grade is A");
    }else if(score >= bestScore - 20){
      print("Student $order score is $score and grade is B");
    }else if(score >= bestScore - 30){
      print("Student $order score is $score and grade is C");
    }else if(score >= bestScore - 40){
      print("Student $order score is $score and grade is D");
    }else{
      print("Student $order score is $score and grade is F");
    }
    order++;
  });
}
