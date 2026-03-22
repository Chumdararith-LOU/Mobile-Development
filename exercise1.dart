Map<String, int> classifyScores(List<int> scores) {
  Map<String, int> gradeCounts = {'A': 0, 'B': 0, 'C': 0, 'D': 0, 'F': 0};

  for (var score in scores) {
    String grade = switch (score) {
      >= 90 => 'A',
      >= 80 => 'B',
      >= 70 => 'C',
      >= 60 => 'D',
      _ => 'F', 
    };

    gradeCounts[grade] = gradeCounts[grade]! + 1;
  }

  return gradeCounts;
}

void main() {
  List<int> testScores = [95, 82, 67, 91, 73, 58, 88, 45, 76, 99];
  
  Map<String, int> results = classifyScores(testScores);
  
  print('Test Scores: $testScores');
  print('Classification Results: $results');
}