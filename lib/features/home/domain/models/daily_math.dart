class DailyMath {
  final int dailyCalorieGoal;
  final int caloriesEaten;
  final int caloriesBurned;
  final int dailyCalorieBurnGoal;

  const DailyMath({
    required this.dailyCalorieGoal,
    required this.caloriesEaten,
    required this.caloriesBurned,
    required this.dailyCalorieBurnGoal,
  });

  int get caloriesLeft => dailyCalorieGoal - caloriesEaten + caloriesBurned;

  double get calorieBurnProgress => dailyCalorieBurnGoal > 0
      ? (caloriesBurned / dailyCalorieBurnGoal).clamp(0.0, 1.0)
      : 0.0;
}
