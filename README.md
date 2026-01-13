# String Calculator – TDD Kata

Dart implementation of the String Calculator kata built using strict
RED–GREEN–REFACTOR cycles as part of the Incubyte assessment.

## Run Tests
dart test

## Project Overview
This project implements a String Calculator that adds numbers from a string input. The implementation follows the Red-Green-Refactor TDD cycle, where each feature is developed incrementally:

Create a string calculator with a method:

```dart
int add(String numbers)

The method takes a string of numbers separated by delimiters
and returns their sum, while handling various edge cases.


Approach

Followed strict TDD

Every feature was implemented using:

RED – write a failing test

GREEN – write the minimum code to pass

REFACTOR – clean up without changing behavior

Commit history clearly reflects the TDD progression

Focused on:

readability

simplicity

incremental design


## Features Implemented

| # | Feature               | Example           | Output    |
| - | --------------------- | ----------------- | --------- |
| 1 | Empty string          | `add("")`         | `0`       |
| 2 | Single number         | `add("1")`        | `1`       |
| 3 | Multiple numbers      | `add("1,2,3")`    | `6`       |
| 4 | Newline delimiter     | `add("1\n2,3")`   | `6`       |
| 5 | Custom delimiter      | `add("//;\n1;2")` | `3`       |
| 6 | Negative numbers      | `add("-1,2")`     | Exception |
| 7 | Multiple negatives    | `add("-1,-3")`    | Exception |
| 8 | Ignore numbers > 1000 | `add("2,1001")`   | `2`       |

## Project Structure


string_calculator/
├── lib/
│   └── string_calculator.dart
├── test/
│   └── string_calculator_test.dart
├── README.md
├── pubspec.yaml
└── .gitignore


## TDD Evidence

Each feature is implemented with separate RED, GREEN, and REFACTOR commits

No production code was written without a failing test

Commit history shows clear incremental evolution of the solution


## screenshots

<img width="551" height="434" alt="image" src="https://github.com/user-attachments/assets/01a645db-7954-4deb-94f8-d833363815a5" />

<img width="551" height="434" alt="image" src="https://github.com/user-attachments/assets/844c9774-3c6e-454a-a1b5-0c61794f9259" />
