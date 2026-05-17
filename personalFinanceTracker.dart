import 'dart:io';

void main() {
  List<Map<String, dynamic>> expenses = [];
  List<String> categories = ["food", "rent", "transport", "other"];
  print("enter your income: ");
  int income = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;
  print("How many expenses you want to enter?");
  int numExpenses = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;
  for (int i = 0; i < numExpenses; i++) {
    print("Select your category: ");
    for (int j = 0; j < categories.length; j++) {
      print("    ${j + 1}. ${categories[j]}");
    }
    int categoryIndex = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;
    print("enter your expense: ");
    int? expense = int.tryParse(stdin.readLineSync()?.trim() ?? '0') ?? 0;

    expenses.add({
      "expense": expense,
      "category": categories[categoryIndex - 1],
    });
  }
  int totalExpense = 0;
  for (int i = 0; i < expenses.length; i++) {
    totalExpense += (expenses[i]["expense"] as int);
  }

  print("your income is $income and your expense is $totalExpense");
  print("your balance is ${income - totalExpense}");
  print(
    "your savings percentage is ${(income - totalExpense) / income * 100}%",
  );
  print(expenses);
}

