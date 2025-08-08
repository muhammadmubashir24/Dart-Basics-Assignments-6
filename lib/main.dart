import 'dart:io';
import 'dart:math';

void main() {
  // Q1. Fibonacci sequence up to a given number using a for loop
  print("Q1: Enter a number for Fibonacci sequence:");
  int limit = int.parse(stdin.readLineSync()!);
  int a = 0, b = 1;
  print("Fibonacci sequence up to $limit:");
  for (int i = 0; a <= limit; i++) {
    stdout.write("$a ");
    int temp = a + b;
    a = b;
    b = temp;
  }
  print("\n");

  // Q2. Largest element in a list using a for loop
  List<int> numbers = [3, 9, 1, 6, 4, 2, 8, 5, 7];
  int largest = numbers[0];
  for (int i = 1; i < numbers.length; i++) {
    if (numbers[i] > largest) {
      largest = numbers[i];
    }
  }
  print("Q2: Largest element: $largest\n");

  // Q3. Multiplication table of a given number using for loop
  print("Q3: Enter a number for multiplication table:");
  int tableNum = int.parse(stdin.readLineSync()!);
  for (int i = 1; i <= 10; i++) {
    print("$tableNum x $i = ${tableNum * i}");
  }
  print("");

  // Q4. Palindrome check
  print("Q4: Enter a string to check palindrome:");
  String str = stdin.readLineSync()!;
  String reversed = str.split('').reversed.join('');
  if (str == reversed) {
    print('"$str" is a palindrome.');
  } else {
    print('"$str" is not a palindrome.');
  }
  print("");

  // Q5. Right angle triangle pattern
  print("Q5: Enter the number of rows for pattern:");
  int rows = int.parse(stdin.readLineSync()!);
  for (int i = 1; i <= rows; i++) {
    print("${"$i" * i}");
  }
  print("");

  // Q6. Numbers greater than 5
  List<int> numsList = [1, 6, 3, 9, 5, 7, 2, 8];
  print("Q6: Numbers greater than 5:");
  for (int num in numsList) {
    if (num > 5) {
      print(num);
    }
  }
  print("");

  // Q7. Count vowels in a string
  print("Q7: Enter a string to count vowels:");
  String text = stdin.readLineSync()!.toLowerCase();
  int vowelCount = 0;
  for (int i = 0; i < text.length; i++) {
    if ("aeiou".contains(text[i])) {
      vowelCount++;
    }
  }
  print("Number of vowels: $vowelCount\n");

  // Q8. Count digits using while loop
  print("Q8: Enter a number to count digits:");
  int num = int.parse(stdin.readLineSync()!);
  int count = 0;
  int tempNum = num.abs();
  while (tempNum > 0) {
    tempNum ~/= 10;
    count++;
  }
  print("Number of digits in $num: $count\n");

  // Q9. Generate random password of given length
  print("Q9: Enter password length:");
  int passLength = int.parse(stdin.readLineSync()!);
  const chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#\$%^&*()";
  String password = "";
  Random rand = Random();
  int i = 0;
  while (i < passLength) {
    password += chars[rand.nextInt(chars.length)];
    i++;
  }
  print("Generated password: $password\n");

  // Q10. Multiplication table using while loop
  print("Q10: Enter a number for multiplication table (while loop):");
  int numWhile = int.parse(stdin.readLineSync()!);
  int j = 1;
  while (j <= 10) {
    print("$numWhile x $j = ${numWhile * j}");
    j++;
  }

  // OR Create a Dart program that checks if a given string is empty or not using if-else statements.
  print("Q10: Enter a string:");
  String input = stdin.readLineSync()!;

  // Check if the string is empty
  if (input.isEmpty) {
    print("The string is empty.");
  } else {
    print("The string is not empty.");
  }
}
