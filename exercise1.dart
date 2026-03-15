class Student {
  String name;
  double? gpa;
  int year;

  Student(this.name, this.gpa, this.year);

  Student.unknown() 
      : name = 'Unknown', 
        year = 1,
        gpa = null; 

  String status() {
    return 'GPA: ${gpa ?? 'Not Available'}'; 
  }
}

void main() {
  var student1 = Student('Alice', 3.8, 2);
  var student2 = Student('Bob', null, 3);
  var student3 = Student.unknown();

  print('${student1.name} (Year ${student1.year}): ${student1.status()}');
  print('${student2.name} (Year ${student2.year}): ${student2.status()}');
  print('${student3.name} (Year ${student3.year}): ${student3.status()}');
}