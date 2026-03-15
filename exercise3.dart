Future<List<int>> fetchGrades() async {
  await Future.delayed(const Duration(seconds: 2));
  return [85, 92, 78, 95, 88];
}

void main() async {
  print('Please wait...');
  
  try {
    List<int> grades = await fetchGrades();
    
    double average = grades.reduce((a, b) => a + b) / grades.length;
    
    print('Grades successfully fetched: $grades');
    print('Average grade: $average');
    
  } catch (e) {
    print('Error: $e');
  }
}