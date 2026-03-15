Map<String, int> calculateStats(List<int> numbers) {

  int sum = 0;
  for (int i = 0; i < numbers.length; i++) {
    sum = sum + numbers[i];
  }

  // int min = numbers[0];
  // for (int i = 1; i < numbers.length; i++) {
  //   if (numbers[i] < min) {
  //     min = numbers[i];
  //   }
  // }
  
  // int max = numbers[0];
  // for (int i = 1; i < numbers.length; i++) {
  //   if (numbers[i] > max) {
  //     max = numbers[i];
  //   }
  // }

  return {
    'sum': sum,
    'min': numbers.reduce((current, next) => current < next ? current : next),
    'max': numbers.reduce((current, next) => current > next ? current : next),
  };
}

void main() {
  List<int> myGrades = [85, 92, 78, 95, 88];
  
  Map<String, int> stats = calculateStats(myGrades);
  
  print('Grades: $myGrades');
  print('Statistics: $stats');
}