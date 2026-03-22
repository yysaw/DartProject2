void main() {
  Map<String, Map<String, int>> journal = {
    "Егоу": {
      "ОАИП Python": 5,
      "ОАИП C#": 4,
      "ОАИП JAVA": 5,
    },
    "Андрей": {
      "ОАИП Python": 5,
      "ОАИП C#": 5,
      "ОАИП JAVA": 5,
    },
    "Навруз": {
      "ОАИП Python": 3,
      "ОАИП C#": 3,
      "ОАИП JAVA": 4,
    },
    "Цезарь": {
      "ОАИП Python": 5,
      "ОАИП C#": 3,
      "ОАИП JAVA": 2,
    },
    "Галактион": {
      "ОАИП Python": 4,
      "ОАИП C#": 3,
      "ОАИП JAVA": 4,
    },
  };

  List<String> excellent = [];
  List<String> good = [];
  List<String> vibe_coders = [];

  Map<int, int> gradeCount = {2: 0, 3: 0, 4: 0, 5: 0};

  Map<String, List<String>> topStudents = {};
  
  Map<String, int> lebedi = {};

  Map<String, int> student5Count = {};
  
  int max5 = 0;

  journal.forEach((student, subjects) {
    double avg = subjects.values.reduce((a, b) => a + b) / subjects.length;

    if (avg >= 4.5) {
      excellent.add(student);
    } else if (avg >= 3.5) {
      good.add(student);
    } else {
      vibe_coders.add(student);
    }

    for (var grade in subjects.values) {
      gradeCount[grade] = gradeCount[grade]! + 1;
    }

    int fives = subjects.values.where((g) => g == 5).length;
    student5Count[student] = fives;
    if (fives > max5) max5 = fives;

    var lowSubjects =
        subjects.entries.where((e) => e.value < 4).map((e) => e.key).toList();

    if (lowSubjects.isNotEmpty) {
      print("$student: оценки ниже 4 по предметам: $lowSubjects");
    }

    subjects.forEach((subject, grade) {
      topStudents.putIfAbsent(subject, () => []);
      lebedi.putIfAbsent(subject, () => 0);

      if (grade == 5) {
        topStudents[subject]!.add(student);
      }
      if (grade == 2) {
        lebedi[subject] = lebedi[subject]! + 1;
      }
    });
  });

  print("\nКоличество оценок:");
  gradeCount.forEach((grade, count) {
    print("Оценка $grade: $count раз");
  });

  print("\nСтуденты с оценкой 5 по предметам:");
  topStudents.forEach((subject, students) {
    print("$subject: $students");
  });

  print("\nПредметы без двоек:");
  lebedi.forEach((subject, count) {
    if (count == 0) {
      print(subject);
    }
  });

  var leaderWW = lebedi.entries.reduce((a, b) {
    return a.value > b.value ? a : b;
  });
  print("\nПредмет с наибольшим количеством двоек: ${leaderWW.key} (${leaderWW.value})");

  print("\nСтуденты с максимальным количеством 5:");
  student5Count.forEach((student, count) {
    if (count == max5) {
      print("$student: $count пятерок");
    }
  });

  print("\nПары с оценкой 5:");
  journal.forEach((student, subjects) {
    subjects.forEach((subject, grade) {
      if (grade == 5) {
        print("$student — $subject");
      }
    });
  });

  print("\nКоличество студентов:");
  print("Отличники: ${excellent.length}");
  print("Хорошисты: ${good.length}");
  print("Остальные: ${vibe_coders.length}");
}
