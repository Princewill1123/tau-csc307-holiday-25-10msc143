const units = {
  'Temperature': ['Celsius', 'Fahrenheit'],
  'Length': ['m', 'ft', 'cm'],
  'Weight': ['kg', 'lb'],
};

// How many metres or kilograms one unit is worth
const factors = {
  'm': 1.0,
  'ft': 0.3048,
  'cm': 0.01,
  'kg': 1.0,
  'lb': 0.45359237,
};

double convert(double value, String from, String to) {
  if (from == to) return value;
  if (from == 'Celsius') return value * 9 / 5 + 32;
  if (from == 'Fahrenheit') return (value - 32) * 5 / 9;
  return value * factors[from]! / factors[to]!;
}

const gradePoints = {'A': 5, 'B': 4, 'C': 3, 'D': 2, 'E': 1, 'F': 0};

class Course {
  Course(this.title, this.units, this.grade);

  final String title;
  final int units;
  final String grade;
}

double gpa(List<Course> courses) {
  var totalUnits = 0;
  var totalPoints = 0;

  for (final c in courses) {
    totalUnits += c.units;
    totalPoints += c.units * gradePoints[c.grade]!;
  }

  return totalUnits == 0 ? 0 : totalPoints / totalUnits;
}