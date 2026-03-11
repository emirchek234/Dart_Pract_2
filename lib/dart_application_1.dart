void main() {
  // Данные с использованием коллекций
  Map<String, Map<String, int>> journal = {
    'Иванов Иван': {
      'Математика': 5,
      'Физика': 4,
      'Программирование': 5,
      'История': 3,
    },
    'Петров Петр': {
      'Математика': 4,
      'Физика': 4,
      'Программирование': 3,
      'История': 4,
    },
    'Сидорова Мария': {
      'Математика': 5,
      'Физика': 5,
      'Программирование': 5,
      'История': 5,
    },
    'Смирнова Анна': {
      'Математика': 3,
      'Физика': 2,
      'Программирование': 3,
      'История': 4,
    },
  };

  Set<String> subjects = {'Математика', 'Физика', 'Программирование', 'История'};
  List<String> subjectsList = subjects.toList();

  print('=== РАСШИРЕННЫЙ ОТЧЕТ ===\n');

  // 1. Сводная таблица
  print('1. СВОДНАЯ ТАБЛИЦА:');
  print('Студент'.padRight(15) + subjectsList.map((s) => s.substring(0, 5)).join('  ') + '  Ср.балл');
  
  Map<String, double> studentAvg = {};
  Map<String, double> subjectAvg = {};
  
  for (var student in journal.keys) {
    double sum = 0;
    for (var subject in subjectsList) {
      sum += journal[student]![subject]!;
    }
    studentAvg[student] = sum / subjectsList.length;
    
    String row = student.padRight(15);
    for (var subject in subjectsList) {
      row += journal[student]![subject]!.toString().padLeft(5);
    }
    print('$row  ${studentAvg[student]!.toStringAsFixed(2)}');
  }
  
  // Средние по предметам
  print('\nСредние по предметам:');
  for (var subject in subjectsList) {
    double sum = 0;
    for (var student in journal.keys) {
      sum += journal[student]![subject]!;
    }
    subjectAvg[subject] = sum / journal.length;
    print('$subject: ${subjectAvg[subject]!.toStringAsFixed(2)}');
  }

  // 2. Поиск по фамилии
  print('\n2. ПОИСК (Петров):');
  var found = journal.entries.firstWhere(
    (e) => e.key.contains('Петров'),
    orElse: () => MapEntry('', {}),
  );
  
  if (found.key.isNotEmpty) {
    print('${found.key}:');
    found.value.forEach((subject, grade) {
      print('  $subject: $grade');
    });
    
    double avg = studentAvg[found.key]!;
    print('  Средний: ${avg.toStringAsFixed(2)}');
    
    String category = avg >= 4.5 ? 'Отличник' : (avg >= 3.5 ? 'Хорошист' : 'Остальные');
    print('  Категория: $category');
  }

  // 3. Уникальные оценки
  print('\n3. УНИКАЛЬНЫЕ ОЦЕНКИ:');
  Set<int> uniqueGrades = {};
  journal.values.forEach((grades) {
    uniqueGrades.addAll(grades.values);
  });
  print(uniqueGrades.toList()..sort());

  // 4. Макс/мин оценки
  print('\n4. МАКС/МИН ОЦЕНКИ:');
  for (var subject in subjectsList) {
    List<int> grades = journal.values.map((s) => s[subject]!).toList();
    int max = grades.reduce((a, b) => a > b ? a : b);
    int min = grades.reduce((a, b) => a < b ? a : b);
    
    var maxStudents = journal.entries
        .where((e) => e.value[subject] == max)
        .map((e) => e.key)
        .join(', ');
    var minStudents = journal.entries
        .where((e) => e.value[subject] == min)
        .map((e) => e.key)
        .join(', ');
    
    print('$subject:');
    print('  Макс: $max ($maxStudents)');
    print('  Мин: $min ($minStudents)');
  }

  // 5. Студенты с одной двойкой
  print('\n5. СТУДЕНТЫ С ОДНОЙ ДВОЙКОЙ:');
  journal.forEach((student, grades) {
    var twos = grades.entries.where((e) => e.value == 2).toList();
    if (twos.length == 1) {
      print('$student - ${twos.first.key}');
    }
  });

  // 6. Предметы выше общего среднего
  print('\n6. ПРЕДМЕТЫ ВЫШЕ СРЕДНЕГО:');
  double totalAvg = studentAvg.values.reduce((a, b) => a + b) / studentAvg.length;
  print('Общий средний: ${totalAvg.toStringAsFixed(2)}');
  
  subjectAvg.forEach((subject, avg) {
    if (avg > totalAvg) {
      print('$subject: ${avg.toStringAsFixed(2)}');
    }
  });

  // 7. Категории успеваемости
  print('\n7. КАТЕГОРИИ:');
  var categories = studentAvg.values.fold(
    {'Отличники': 0, 'Хорошисты': 0, 'Остальные': 0},
    (map, avg) {
      if (avg >= 4.5) map['Отличники'] = map['Отличники']! + 1;
      else if (avg >= 3.5) map['Хорошисты'] = map['Хорошисты']! + 1;
      else map['Остальные'] = map['Остальные']! + 1;
      return map;
    },
  );
  
  categories.forEach((key, value) => print('$key: $value'));
}