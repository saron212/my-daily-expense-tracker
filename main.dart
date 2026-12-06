void main() {
  // =====================================================
  // SECTION 1: VARIABLES AND NULL SAFETY
  // =====================================================
  String studentName = "Abebe Kebede";
  double initialBudget = 1000.0;

  // Optional note uses String? because it can be null (null safety).
  String? studentNote = null;

  // =====================================================
  // SECTION 2: LISTS AND MAPS (FIVE EXPENSES)
  // =====================================================
  List<Map<String, dynamic>> expenses = [
    {
      "title": "Lunch",
      "amount": 120.0,
      "category": "Food",
      "note": "Ate at the campus cafeteria",
    },
    {
      "title": "Bus Fare",
      "amount": 30.0,
      "category": "Transport",
      "note": null,
    },
    {
      "title": "Notebook",
      "amount": 85.0,
      "category": "School Supplies",
      "note": "For the new semester",
    },
    {
      "title": "Internet",
      "amount": 250.0,
      "category": "Utilities",
      "note": null,
    },
    {
      "title": "Coffee",
      "amount": 45.0,
      "category": "Food",
      "note": "Met a friend",
    },
  ];

  // =====================================================
  // SECTION 3: DISPLAY REPORT
  // =====================================================
  displayReport(studentName, initialBudget, studentNote, expenses);
}

// -----------------------------------------------------
// CALCULATION FUNCTIONS (each takes parameters)
// -----------------------------------------------------

// Total of all expenses.
double calculateTotal(List<Map<String, dynamic>> expenses) {
  double total = 0.0;
  for (int i = 0; i < expenses.length; i++) {
    total = total + (expenses[i]["amount"] as double);
  }
  return total;
}

// Remaining budget after expenses.
double calculateRemaining(double budget, double total) {
  return budget - total;
}

// Average expense.
double calculateAverage(List<Map<String, dynamic>> expenses) {
  if (expenses.isEmpty) {
    return 0.0;
  }
  return calculateTotal(expenses) / expenses.length;
}

// Most expensive expense.
Map<String, dynamic> findMostExpensive(List<Map<String, dynamic>> expenses) {
  Map<String, dynamic> mostExpensive = expenses[0];
  for (int i = 1; i < expenses.length; i++) {
    if ((expenses[i]["amount"] as double) >
        (mostExpensive["amount"] as double)) {
      mostExpensive = expenses[i];
    }
  }
  return mostExpensive;
}

// Cheapest expense.
Map<String, dynamic> findCheapest(List<Map<String, dynamic>> expenses) {
  Map<String, dynamic> cheapest = expenses[0];
  for (int i = 1; i < expenses.length; i++) {
    if ((expenses[i]["amount"] as double) <
        (cheapest["amount"] as double)) {
      cheapest = expenses[i];
    }
  }
  return cheapest;
}

// Unique categories using a Set.
Set<String> getUniqueCategories(List<Map<String, dynamic>> expenses) {
  Set<String> categories = {};
  for (int i = 0; i < expenses.length; i++) {
    categories.add(expenses[i]["category"] as String);
  }
  return categories;
}

// Count expenses above a given amount (for example 100 ETB).
int countExpensesAbove(
    List<Map<String, dynamic>> expenses, double limit) {
  int count = 0;
  for (int i = 0; i < expenses.length; i++) {
    if ((expenses[i]["amount"] as double) > limit) {
      count++;
    }
  }
  return count;
}

// -----------------------------------------------------
// DISPLAY FUNCTION
// -----------------------------------------------------
void displayReport(
  String studentName,
  double initialBudget,
  String? studentNote,
  List<Map<String, dynamic>> expenses,
) {
  double total = calculateTotal(expenses);
  double remaining = calculateRemaining(initialBudget, total);
  double average = calculateAverage(expenses);
  Map<String, dynamic> mostExpensive = findMostExpensive(expenses);
  Map<String, dynamic> cheapest = findCheapest(expenses);
  Set<String> categories = getUniqueCategories(expenses);
  int above100 = countExpensesAbove(expenses, 100.0);

  // =====================================================
  // HEADER
  // =====================================================
  print("==================================================");
  print("           DAILY EXPENSE TRACKER");
  print("==================================================");
  print("Student Name   : $studentName");
  print("Initial Budget : $initialBudget ETB");

  // Null safety check for the optional note.
  if (studentNote == null) {
    print("Note           : No note provided");
  } else {
    print("Note           : $studentNote");
  }

  // =====================================================
  // SECTION 4: EXPENSE LIST (LOOPS)
  // =====================================================
  print("--------------------------------------------------");
  print("EXPENSE LIST");
  print("--------------------------------------------------");
  for (int i = 0; i < expenses.length; i++) {
    Map<String, dynamic> expense = expenses[i];
    String note = expense["note"] ?? "no note";
    print("${i + 1}. ${expense["title"]} "
        "| ${expense["category"]} "
        "| ${expense["amount"]} ETB "
        "| Note: $note");
  }

  // =====================================================
  // SECTION 5: TOTALS AND AVERAGE
  // =====================================================
  print("--------------------------------------------------");
  print("SUMMARY");
  print("--------------------------------------------------");
  print("Total Expenses : $total ETB");
  print("Remaining Budget: $remaining ETB");
  print("Average Expense : $average ETB");

  // =====================================================
  // SECTION 6: MOST AND CHEAPEST
  // =====================================================
  print("--------------------------------------------------");
  print("MOST AND CHEAPEST EXPENSES");
  print("--------------------------------------------------");
  print("Most Expensive  : ${mostExpensive["title"]} "
      "(${mostExpensive["amount"]} ETB)");
  print("Cheapest Expense: ${cheapest["title"]} "
      "(${cheapest["amount"]} ETB)");

  // =====================================================
  // SECTION 7: BUDGET CHECK (CONDITIONS)
  // =====================================================
  print("--------------------------------------------------");
  print("BUDGET STATUS");
  print("--------------------------------------------------");
  if (remaining >= 0) {
    print("Status: WITHIN BUDGET");
  } else {
    print("Status: OVER BUDGET");
    print("You are over budget by ${-remaining} ETB");
  }

  // =====================================================
  // SECTION 8: UNIQUE CATEGORIES (SET)
  // =====================================================
  print("--------------------------------------------------");
  print("UNIQUE CATEGORIES (${categories.length})");
  print("--------------------------------------------------");
  for (String category in categories) {
    print("- $category");
  }

  // =====================================================
  // SECTION 9: EXPENSES ABOVE 100 ETB
  // =====================================================
  print("--------------------------------------------------");
  print("COUNT ABOVE 100 ETB");
  print("--------------------------------------------------");
  print("Expenses above 100 ETB: $above100");
  print("==================================================");
}
