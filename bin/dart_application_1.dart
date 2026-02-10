import 'dart:io';
import 'package:dart_application_1/dart_application_1.dart' as dart_application_1;
import 'dart:math';
void main(List<String> arguments) {
  print("1 число: ");
  String one = stdin.readLineSync()!;
  print("2 число");
  String two = stdin.readLineSync()!;

  double a = double.parse(one);
  double b = double.parse(two);

  //Арифметические операторы
  print("\nАрифметические операторы");

  print('$a + $b = ${a + b}');
  
  print('$a - $b = ${a - b}');

  print('$a * $b = ${a * b}');
  
  print('$a / $b = ${a / b}');
  
  print('$a ~/ $b = ${a ~/ b}');
  
  print('$a % $b = ${a % b}');
  
  print('pow($a, $b) = ${pow(a, b)}t');

  //Операторы сравнения
  print("\nОператоры сравнения");

  print("$a == $b: ${a==b}");

  print('$a != $b: ${a!=b}');
  
  print('$a > $b: ${a>b}');
  
  print('$a < $b: ${a < b}');
  
  print('$a >= $b: ${a >= b}');
  
  print('$a <= $b: ${a <= b}');

  //Логические операции
  print("\nЛогические операторы: ");
  
  bool op1 = true;
  bool op2 = false;
  int x = 15;
  int y = 20;
  
  print('\nЛогическое И (&&):');
  if (x > 10 && y > 15) {
    print('Условие: $x > 10 && $y > 15 = true');
  } else {
    print('Условие: $x > 10 && $y > 15 = false');
  }
  
  print('\nЛогическое ИЛИ (||):');
  if (x < 10 || y > 15) {
    print('Условие: $x < 10 || $y > 15 = true');
  } else {
    print('Условие: $x < 10 || $y > 15 = false');
  }
  
  print('\nЛогическое НЕ (!):');
  bool isNotTrue = !op1;
  print('!$op1 = $isNotTrue');
}
