import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Table for offline cached 366 daily scriptures
class KjvVerses extends Table {
  IntColumn get dayOfYear => integer()();
  TextColumn get reference => text()();
  TextColumn get verseText => text()();
  TextColumn get theme => text()();

  @override
  Set<Column> get primaryKey => {dayOfYear};
}

// Table for Workout Logs
class WorkoutLogs extends Table {
  TextColumn get id => text()();
  TextColumn get workoutType => text()();
  DateTimeColumn get date => dateTime()();
  IntColumn get durationMinutes => integer()();
  IntColumn get caloriesBurned => integer()();
  TextColumn get notes => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

// Table for Food Logs
class FoodLogs extends Table {
  TextColumn get id => text()();
  TextColumn get mealType => text()(); // Breakfast, Lunch, Dinner, Snack
  DateTimeColumn get date => dateTime()();
  TextColumn get foodName => text()();
  IntColumn get calories => integer()();
  IntColumn get proteinGrams => integer()();
  IntColumn get carbsGrams => integer()();
  IntColumn get fatGrams => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

// Table for Daily Readiness Logs
class ReadinessLogs extends Table {
  DateTimeColumn get date => dateTime()();
  RealColumn get sleepHours => real()();
  BoolColumn get lastMealThreeHoursBeforeBed => boolean()();
  IntColumn get sorenessScale => integer()();
  IntColumn get stressScale => integer()();
  IntColumn get gutScale => integer()();
  IntColumn get totalScore => integer()();
  TextColumn get label => text()();

  @override
  Set<Column> get primaryKey => {date};
}

// Table for Private Journal Entries
class JournalEntries extends Table {
  TextColumn get id => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get title => text()();
  IntColumn get moodEmojiIndex => integer()();
  TextColumn get reflection => text()();
  TextColumn get gratitude => text()();

  @override
  Set<Column> get primaryKey => {id};
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'cross_factor_fit.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}

// Riverpod provider for database access
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase(_openConnection());
  ref.onDispose(() => db.close());
  return db;
});

class AppDatabase {
  final LazyDatabase? connection;
  AppDatabase([this.connection]);

  // Skeleton class until drift_dev build_runner is executed
  Future<void> close() async {}
}
