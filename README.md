# My Daily Expense Tracker

## 1. About the Project

**My Daily Expense Tracker** is a beginner-friendly, console-based Dart application that helps a student track their daily spending. The program stores a student's name and an initial budget, records a list of daily expenses, and then calculates useful information such as total spending, remaining budget, and the average expense.

It also identifies the most expensive and cheapest expenses, checks whether the student is within or over budget, lists unique expense categories, and counts how many expenses are above 100 ETB. Optional notes are supported using Dart's null safety features.

This project was built as part of the **BeXpert – Dart Programming Fundamentals** course to demonstrate the core concepts of the Dart programming language.

## 2. Features

The following features are implemented in `main.dart`:

- Stores the student's name and initial budget.
- Stores five expenses using a `List` of `Map`s.
- Calculates the **total expenses**.
- Calculates the **average expense**.
- Calculates the **remaining budget**.
- Finds the **most expensive** expense.
- Finds the **cheapest** expense.
- Checks whether the student is **within or over budget**.
- Displays **unique expense categories** using a `Set`.
- Counts the number of **expenses above 100 ETB**.
- Supports **optional expense notes** using null safety (`String?`).
- Displays a well-formatted report with clear section headings.

## 3. Technologies Used

- **Language:** Dart
- **Type:** Console-based application
- **Output:** `print()` statements
- **Dependencies:** None (no external packages)
- **Framework:** None (no Flutter)

## 4. Dart Concepts Demonstrated

This project demonstrates the six core topics covered in the course:

| Topic | Where It Is Used |
| --- | --- |
| **Variables and Null Safety** | `studentName`, `initialBudget`, and the optional `String? studentNote` |
| **Operators and String Interpolation** | Arithmetic for totals and averages, `-remaining`, and strings like `"$total ETB"` |
| **Conditions** | `if`/`else` for budget status and the null check for the note |
| **Functions and Parameters** | Separate functions such as `calculateTotal`, `calculateAverage`, and `displayReport` |
| **Lists, Maps, and Sets** | `List<Map<String, dynamic>>` for expenses and a `Set<String>` for unique categories |
| **Loops** | `for` loops to process expenses, find min/max values, and display results |

## 5. How to Run the Project

Make sure the Dart SDK is installed on your computer. Open a terminal in the `Daily Expense Tracker` project folder and run the following command:

```bash
dart run main.dart
```

The expense report will be displayed in the console. No additional packages or setup steps are required.

## 6. Sample Output

The program produces the following output:

```text
==================================================
           DAILY EXPENSE TRACKER
==================================================
Student Name   : Abebe Kebede
Initial Budget : 1000.0 ETB
Note           : No note provided
--------------------------------------------------
EXPENSE LIST
--------------------------------------------------
1. Lunch | Food | 120.0 ETB | Note: Ate at the campus cafeteria
2. Bus Fare | Transport | 30.0 ETB | Note: no note
3. Notebook | School Supplies | 85.0 ETB | Note: For the new semester
4. Internet | Utilities | 250.0 ETB | Note: no note
5. Coffee | Food | 45.0 ETB | Note: Met a friend
--------------------------------------------------
SUMMARY
--------------------------------------------------
Total Expenses : 530.0 ETB
Remaining Budget: 470.0 ETB
Average Expense : 106.0 ETB
--------------------------------------------------
MOST AND CHEAPEST EXPENSES
--------------------------------------------------
Most Expensive  : Internet (250.0 ETB)
Cheapest Expense: Bus Fare (30.0 ETB)
--------------------------------------------------
BUDGET STATUS
--------------------------------------------------
Status: WITHIN BUDGET
--------------------------------------------------
UNIQUE CATEGORIES (4)
--------------------------------------------------
- Food
- Transport
- School Supplies
- Utilities
--------------------------------------------------
COUNT ABOVE 100 ETB
--------------------------------------------------
Expenses above 100 ETB: 2
==================================================
```

## 7. Author

**Abebe Kebede**

Course: BeXpert – Dart Programming Fundamentals

## 8. Project

- **Project Name:** My Daily Expense Tracker
- **Project Type:** Console-based Dart Application
- **Main File:** `main.dart`
- **Purpose:** Educational assignment demonstrating fundamental Dart concepts
