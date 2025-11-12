// main function to run the program
void main() {
  // 1. Create variables of different data types
  String name = "Hannan Ashrafy";
  int age = 25;
  double height = 5.9; 
  bool isStudent = true;

  // 4. Use string interpolation to display the results
  print("Name: $name, Age: $age, Height: $height, Is Student: $isStudent");

  // Call the functions and display their results
  double weight = 70.0; // Weight in kg
  double heightInMeters = height * 0.3048; // Convert height to meters for BMI
  
  double bmi = calculateBMI(weight, heightInMeters);
  print("BMI: ${bmi.toStringAsFixed(1)}"); // Print BMI rounded to one decimal place

  int score = 85;
  String grade = getGrade(score);
  print("Grade: $grade");
}

// 2. Write a function called calculateBMI
// It takes weight (double) and height (double) as parameters
// and returns the BMI as a double.
double calculateBMI(double weight, double height) {
  // BMI formula: weight (kg) / (height (m))^2
  return weight / (height * height);
}

// 3. Write a function called getGrade
// It takes a score (int) and returns a grade (String).
String getGrade(int score) {
  if (score >= 90 && score <= 100) {
    return "A";
  } else if (score >= 80 && score < 90) {
    return "B";
  } else if (score >= 70 && score < 80) {
    return "C";
  } else if (score >= 60 && score < 70) {
    return "D";
  } else {
    return "F";
  }
}