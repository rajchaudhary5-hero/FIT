class UserFitnessData {
  final int age;
  final String gender;
  final double height;
  final double weight;

  final String? goal;
  final double? targetWeight;
  final String? workoutPlace;

  final String? experience;
  final int? workoutDays;
  final int? workoutMinutes;
  final String? equipment;
  final String? medicalCondition;

  const UserFitnessData({
    required this.age,
    required this.gender,
    required this.height,
    required this.weight,
    this.goal,
    this.targetWeight,
    this.workoutPlace,
    this.experience,
    this.workoutDays,
    this.workoutMinutes,
    this.equipment,
    this.medicalCondition,
  });

  UserFitnessData copyWith({
    int? age,
    String? gender,
    double? height,
    double? weight,
    String? goal,
    double? targetWeight,
    String? workoutPlace,
    String? experience,
    int? workoutDays,
    int? workoutMinutes,
    String? equipment,
    String? medicalCondition,
  }) {
    return UserFitnessData(
      age: age ?? this.age,
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      goal: goal ?? this.goal,
      targetWeight: targetWeight ?? this.targetWeight,
      workoutPlace: workoutPlace ?? this.workoutPlace,
      experience: experience ?? this.experience,
      workoutDays: workoutDays ?? this.workoutDays,
      workoutMinutes: workoutMinutes ?? this.workoutMinutes,
      equipment: equipment ?? this.equipment,
      medicalCondition: medicalCondition ?? this.medicalCondition,
    );
  }
}