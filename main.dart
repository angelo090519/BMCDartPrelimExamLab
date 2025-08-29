import 'dart:io';

//program to calculate a student's final grade and determine pass/fail.
void main() {
 double passingGrade = 60.0;
 double assignmentWeight = 0.2;
 double midtermWeight = 0.3;
 double finalExamWeight = 0.5;

stdout.write('Enter student\'s name: ');
String? name = stdin.readLineSync();
if (name == null || name.isEmpty) {
print('Invalid name.');
return;
}

double readScore(String prompt) {
stdout.write(prompt);
try {
double score = double.parse(stdin.readLineSync()!);
return score;
} catch (e) {
print('Invalid input.');
exit(1);
}
}

double assignment = readScore('Enter assignment score: ');
double midterm = readScore('Enter midterm score: ');
double finalExam = readScore('Enter final exam score: ');

double finalGrade = assignment * assignmentWeight +
midterm * midtermWeight +
finalExam * finalExamWeight;

String result = finalGrade >= passingGrade ? 'Passed' : 'Failed';

print('\nStudent: $name');
print('Assignment: ${assignment.toStringAsFixed(1)}');
print('Midterm: ${midterm.toStringAsFixed(1)}');
print('Final Exam: ${finalExam.toStringAsFixed(1)}');
print('Final Grade: ${finalGrade.toStringAsFixed(1)}');
print('Result: $result');
}


