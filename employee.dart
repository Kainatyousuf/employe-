import 'dart:io';

void main() {
  List<String> names = [];
  List<double> salaries = [];

  // Fixed 3 employees 
  for (int i = 0; i < 3; i++) {
    print("Employee name:");
    names.add(stdin.readLineSync()!);

    print("Salary:");
    salaries.add(double.parse(stdin.readLineSync()!));
  }

  print("\n1: Highest Salary");
  print("2: Lowest Salary");
  print("3: Search Salary");

  print("Choice enter karein:");
  int choice = int.parse(stdin.readLineSync()!);

  switch (choice) {
    case 1:
      double max = salaries[0];
      int index = 0;

      for (int i = 0; i < 3; i++) {
        if (salaries[i] > max) {
          max = salaries[i];
          index = i;
        }
      }

      print("Highest Salary:");
      print("${names[index]} - $max");
      break;

    case 2:
      double min = salaries[0];
      int index = 0;

      for (int i = 0; i < 3; i++) {
        if (salaries[i] < min) {
          min = salaries[i];
          index = i;
        }
      }

      print("Lowest Salary:");
      print("${names[index]} - $min");
      break;

    case 3:
      print("Enter salary:");
      double s = double.parse(stdin.readLineSync()!);

      for (int i = 0; i < 3; i++) {
        if (salaries[i] >= s) {
          print("${names[i]} - ${salaries[i]}");
        }
      }
      break;

    default:
      print("Invalid choice");
  }
}