import 'dart:io';
import 'utilites.dart';

void main(){

  /* Write a function analyzeScores that takes an array of scores as a
    parameter. The function should calculate the average, then determine and
    print how many scores are above or equal to the average and how many scores
    are below the average. */

  List<double> scores = getScoresArrayFromUser(); // from utilites file
  print(scores);
  analyzeScores(scores);
}

// Function to calculate the average
double getAverageOfScores(List<double> scores){
  double sum = 0;
  double average = 0;
  scores.forEach((score){
    sum += score;
  });
  average = sum / scores.length;
  return average;
}

// Function to print how many scores are above, equal & below
void analyzeScores(List<double> scores){
  int above = 0;
  int below = 0;
  int equal = 0;
  double average = getAverageOfScores(scores);
  scores.forEach((score){
    if(score > average){
      above++;
    }else if(score < average){
      below++;
    }else{
      equal++;
    }
  });
  print("Above Average: $above");
  print("Below Average: $below");
  print("Equal Average: $equal");
}
