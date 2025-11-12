import 'dart:math';

void main() {
  // 1. Create a List<String> of student names
  List<String> studentNames = ["Alice", "Bob", "Charlie", "Diana", "Eve"];

  // 2. Create a Map<String, int> to store student scores
  Map<String, int> studentScores = {};

  // 3. Use a for loop to assign random scores (60-100) to each student
  Random random = Random();
  for (String name in studentNames) {
    // Generates a random integer from 0 to 40, then adds 60
    studentScores[name] = random.nextInt(41) + 60;
  }

  print("Student Scores: $studentScores");

  // 4. Find and display highest, lowest, and average scores
  String highestScorer = '';
  String lowestScorer = '';
  int highestScore = -1;
  int lowestScore = 101;
  double totalScore = 0;

  studentScores.forEach((name, score) {
    if (score > highestScore) {
      highestScore = score;
      highestScorer = name;
    }
    if (score < lowestScore) {
      lowestScore = score;
      lowestScorer = name;
    }
    totalScore += score;
  });

  double averageScore = totalScore / studentNames.length;

  print("\n--- Analysis ---");
  print("Highest Score: $highestScorer with $highestScore points.");
  print("Lowest Score: $lowestScorer with $lowestScore points.");
  print("Average Score: ${averageScore.toStringAsFixed(2)}");

  // 5. Use a switch statement (or if-else for ranges) to categorize students
  print("\n--- Student Categories ---");
  studentScores.forEach((name, score) {
    String category;
    if (score >= 90) {
      category = "Excellent";
    } else if (score >= 80) {
      category = "Good";
    } else if (score >= 70) {
      category = "Average";
    } else {
      category = "Needs Improvement";
    }
    print("$name: $score ($category)");
  });
}