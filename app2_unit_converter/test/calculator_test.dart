import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/logic/calculator.dart';

void main() {
  test('converts Celsius to Fahrenheit', () {
    expect(convert(100, 'Celsius', 'Fahrenheit'), 212);
  });

  test('calculates GPA', () {
    final list = [Course('A1', 3, 'A'), Course('B1', 3, 'C')];
    expect(gpa(list), 4);
  });
}