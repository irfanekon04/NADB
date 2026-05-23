import 'dart:io';

void main() {
  final List<Map<String, dynamic>> students = [];

  while (true) {
    print("1. Add Student");
    print("2. View Students");
    print("3. Remove Student");
    print("4. Exit");
    stdout.write("Enter your choice: ");
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addStudent(students);
        break;
      case '2':
        viewStudents(students);
        break;
      case '3':
        removeStudent(students);
        break;
      case '4':
        exit(0);
      default:
        print("Invalid choice, please try again.");
    }
  }
}

void addStudent(List<Map<String, dynamic>> students) {
  stdout.write("Name: ");
  final name = stdin.readLineSync();
  stdout.write("Marks: ");
  final marks = int.parse(stdin.readLineSync()!);
  students.add({"name": name, "marks": marks});
  print(students);
}

void viewStudents(List<Map<String, dynamic>> students) {
  if (students.isEmpty) {
    print("No students to display.");
    return;
  }
  for (var student in students) {
    print("Name: ${student['name']}, Marks: ${student['marks']}");
  }
}

void removeStudent(List<Map<String, dynamic>> students) {
  stdout.write("Enter the name of the student to remove: ");
  final name = stdin.readLineSync();
  if (name == null || name.isEmpty) {
    print("Invalid name.");
    return;
  }
  final initialLength = students.length;

  students.removeWhere((student) => student['name'] == name);
  if (students.length == initialLength) {
    print("Student $name not found.");
  } else {
    print("Student $name removed.");
  }
  return;
}
