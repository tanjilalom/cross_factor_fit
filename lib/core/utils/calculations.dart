enum Gender { male, female }

enum ActivityLevel {
  sedentary,
  lightlyActive,
  moderatelyActive,
  veryActive,
  eliteAthlete,
}

enum FitnessGoal {
  fatLoss,
  maintain,
  muscleGain,
  endurance,
  generalFitness,
}

enum BodyGoal {
  lean,
  athletic,
  muscular,
  toned,
}

enum NutritionFocus {
  standard,
  dash,
  diabetic,
}

class NutritionTargets {
  final int totalCalories;
  final int proteinGrams;
  final int carbsGrams;
  final int fatGrams;
  final int sodiumCapMg;
  final int potassiumTargetMg;
  final int fiberTargetG;
  final int fluidTargetFlOz;

  const NutritionTargets({
    required this.totalCalories,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
    required this.sodiumCapMg,
    required this.potassiumTargetMg,
    required this.fiberTargetG,
    required this.fluidTargetFlOz,
  });
}

class PortionGuide {
  final double leanMeatFishOz;
  final double wholeGrainsTubersCups;
  final double oliveOilTbsp;
  final double avocadoFraction; // e.g. 0.25 for 1/4 avocado
  final String fibrousGreensCups; // e.g. "1.5 to 2 cups"

  const PortionGuide({
    required this.leanMeatFishOz,
    required this.wholeGrainsTubersCups,
    required this.oliveOilTbsp,
    required this.avocadoFraction,
    required this.fibrousGreensCups,
  });
}

class BmiResult {
  final double bmi;
  final String message;

  const BmiResult({required this.bmi, required this.message});
}

class ReadinessResult {
  final int totalScore;
  final String label; // "Ready", "Steady", "Take it easy"
  final String shortTip;

  const ReadinessResult({
    required this.totalScore,
    required this.label,
    required this.shortTip,
  });
}

class Calculations {
  /// Base BMR using Mifflin-St Jeor:
  /// Men: 10 x kg + 6.25 x cm - 5 x age + 5
  /// Women: 10 x kg + 6.25 x cm - 5 x age - 161
  /// kg = lb x 0.4536, cm = inches x 2.54
  static int calculateDailyCalories({
    required Gender gender,
    required int age,
    required double heightInches,
    required double weightLb,
    required ActivityLevel activityLevel,
    required FitnessGoal goal,
  }) {
    final double weightKg = weightLb * 0.4536;
    final double heightCm = heightInches * 2.54;

    double bmr;
    if (gender == Gender.male) {
      bmr = 10 * weightKg + 6.25 * heightCm - 5 * age + 5;
    } else {
      bmr = 10 * weightKg + 6.25 * heightCm - 5 * age - 161;
    }

    double activityMultiplier;
    switch (activityLevel) {
      case ActivityLevel.sedentary:
        activityMultiplier = 1.2;
        break;
      case ActivityLevel.lightlyActive:
        activityMultiplier = 1.375;
        break;
      case ActivityLevel.moderatelyActive:
        activityMultiplier = 1.55;
        break;
      case ActivityLevel.veryActive:
        activityMultiplier = 1.725;
        break;
      case ActivityLevel.eliteAthlete:
        activityMultiplier = 1.9;
        break;
    }

    double tdee = bmr * activityMultiplier;

    if (goal == FitnessGoal.fatLoss) {
      tdee -= 500;
    } else if (goal == FitnessGoal.muscleGain) {
      tdee += 300;
    }

    final int floor = (gender == Gender.male) ? 1500 : 1200;
    final int finalCalories = tdee.round();
    return finalCalories < floor ? floor : finalCalories;
  }

  /// Calculates macro splits in grams and daily limits based on Section 7:
  /// Standard: 34% P, 41% C, 25% F
  /// DASH: 20% P, 55% C, 25% F
  /// Diabetic: 30% P, 40% C, 30% F
  /// Grams: Protein = cal / 4, Carbs = cal / 4, Fat = cal / 9
  static NutritionTargets calculateNutritionTargets({
    required int dailyCalories,
    required NutritionFocus focus,
    required Gender gender,
  }) {
    double proteinPct;
    double carbsPct;
    double fatPct;
    int sodiumCap;
    int potassiumTarget;
    int fiberTarget;
    int fluidTarget;

    switch (focus) {
      case NutritionFocus.standard:
        proteinPct = 0.34;
        carbsPct = 0.41;
        fatPct = 0.25;
        sodiumCap = 2300;
        potassiumTarget = (gender == Gender.male) ? 3400 : 2600;
        fiberTarget = (gender == Gender.male) ? 38 : 25;
        fluidTarget = (gender == Gender.male) ? 122 : 91;
        break;
      case NutritionFocus.dash:
        proteinPct = 0.20;
        carbsPct = 0.55;
        fatPct = 0.25;
        sodiumCap = 1500;
        potassiumTarget = 4700;
        fiberTarget = 40;
        fluidTarget = (gender == Gender.male) ? 122 : 91;
        break;
      case NutritionFocus.diabetic:
        proteinPct = 0.30;
        carbsPct = 0.40;
        fatPct = 0.30;
        sodiumCap = 2300;
        potassiumTarget = (gender == Gender.male) ? 3400 : 2600;
        fiberTarget = 40;
        fluidTarget = (gender == Gender.male) ? 122 : 91;
        break;
    }

    final int proteinGrams = ((dailyCalories * proteinPct) / 4).round();
    final int carbsGrams = ((dailyCalories * carbsPct) / 4).round();
    final int fatGrams = ((dailyCalories * fatPct) / 9).round();

    return NutritionTargets(
      totalCalories: dailyCalories,
      proteinGrams: proteinGrams,
      carbsGrams: carbsGrams,
      fatGrams: fatGrams,
      sodiumCapMg: sodiumCap,
      potassiumTargetMg: potassiumTarget,
      fiberTargetG: fiberTarget,
      fluidTargetFlOz: fluidTarget,
    );
  }

  /// Calories left = daily goal - eaten + burned
  static int calculateCaloriesLeft({
    required int dailyGoal,
    required int caloriesEaten,
    required int caloriesBurned,
  }) {
    return dailyGoal - caloriesEaten + caloriesBurned;
  }

  /// Workout Calorie Burn:
  /// Calories = activity value x weight in kg x hours
  static int calculateWorkoutBurn({
    required double activityValue,
    required double weightLb,
    required double durationMinutes,
  }) {
    final double weightKg = weightLb * 0.4536;
    final double hours = durationMinutes / 60.0;
    return (activityValue * weightKg * hours).round();
  }

  /// Portion guide per meal:
  /// Lean meat or fish (oz) = protein grams / 7
  /// Grains or tubers (cups) = carb grams / 40
  /// Olive oil (tbsp) = fat grams / 14
  static PortionGuide calculatePortions({
    required int totalProteinGrams,
    required int totalCarbsGrams,
    required int totalFatGrams,
    required int mealsPerDay,
  }) {
    final double mealProtein = totalProteinGrams / mealsPerDay;
    final double mealCarbs = totalCarbsGrams / mealsPerDay;
    final double mealFat = totalFatGrams / mealsPerDay;

    final double meatOz = double.parse((mealProtein / 7.0).toStringAsFixed(1));
    final double grainsCups =
        double.parse((mealCarbs / 40.0).toStringAsFixed(1));
    final double oilTbsp = double.parse((mealFat / 14.0).toStringAsFixed(1));

    // Avocado option = tbsp x 0.18, rounded to nearest 0.25 (1/4)
    final double rawAvocado = oilTbsp * 0.18;
    final double avocado = (rawAvocado * 4).round() / 4.0;

    return PortionGuide(
      leanMeatFishOz: meatOz,
      wholeGrainsTubersCups: grainsCups,
      oliveOilTbsp: oilTbsp,
      avocadoFraction: avocado > 0 ? avocado : 0.25,
      fibrousGreensCups: '1.5 to 2 cups',
    );
  }

  /// BMI = 703 x weight (lb) / height (inches)^2
  static BmiResult calculateBmi({
    required double weightLb,
    required double heightInches,
  }) {
    final double bmi = (703 * weightLb) / (heightInches * heightInches);
    final double roundedBmi = double.parse(bmi.toStringAsFixed(1));

    String message;
    if (bmi < 18.5) {
      message = "Let's build strength and fuel your body well together.";
    } else if (bmi <= 24.9) {
      message = "You're in a healthy range. Keep up the great work.";
    } else if (bmi <= 29.9) {
      message = "Every step counts. Let's keep moving forward together.";
    } else {
      message =
          "Let's work to improve that together, one day at a time. You've got this.";
    }

    return BmiResult(bmi: roundedBmi, message: message);
  }

  /// Readiness Score out of 100:
  /// Sleep: 7+ hrs = 30, 6 hrs = 22, 5 hrs = 14, <5 hrs = 6
  /// Last meal 3+ hrs before bed = 10, otherwise 4
  /// Soreness (1-5): 1=20, 2=15, 3=10, 4=5, 5=0
  /// Stress (1-5): 1=20, 2=15, 3=10, 4=5, 5=0
  /// Gut (1-5): 1=10, 2=7, 3=5, 4=2, 5=0
  /// Water target met: up to 10 points
  static ReadinessResult calculateReadiness({
    required double sleepHours,
    required bool lastMealThreeHoursBeforeBed,
    required int sorenessScale, // 1 to 5
    required int stressScale, // 1 to 5
    required int gutScale, // 1 to 5
    required bool waterTargetMet,
  }) {
    int score = 0;

    // Sleep
    if (sleepHours >= 7.0) {
      score += 30;
    } else if (sleepHours >= 6.0) {
      score += 22;
    } else if (sleepHours >= 5.0) {
      score += 14;
    } else {
      score += 6;
    }

    // Last meal
    score += lastMealThreeHoursBeforeBed ? 10 : 4;

    // Soreness (1 to 5: 1 is best)
    final Map<int, int> scalePoints20 = {1: 20, 2: 15, 3: 10, 4: 5, 5: 0};
    final Map<int, int> scalePoints10 = {1: 10, 2: 7, 3: 5, 4: 2, 5: 0};

    score += scalePoints20[sorenessScale] ?? 10;
    score += scalePoints20[stressScale] ?? 10;
    score += scalePoints10[gutScale] ?? 5;

    // Water
    if (waterTargetMet) {
      score += 10;
    }

    String label;
    String tip;
    if (score >= 75) {
      label = 'Ready';
      tip =
          'Your body is primed for optimal performance today. Keep hydrating and stay consistent!';
    } else if (score >= 50) {
      label = 'Steady';
      tip =
          'Good baseline recovery. Maintain a steady pace and prioritize protein and sleep tonight.';
    } else {
      label = 'Take it easy';
      tip =
          'Prioritize gentle mobility, deep breathing, and restorative rest today.';
    }

    return ReadinessResult(
      totalScore: score,
      label: label,
      shortTip: tip,
    );
  }
}
