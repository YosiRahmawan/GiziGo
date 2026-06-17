/// User model for onboarding data.
/// Contains body metrics input and calculated results.
class UserModel {
  final String? id;
  final String name;
  final String email;
  final String gender;
  final int age;
  final double height; // cm
  final double weight; // kg
  final String activityLevel;
  final String somatotype;
  final double bmi;
  final double bmr;
  final double tdee;
  final DateTime? createdAt;

  const UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.gender,
    required this.age,
    required this.height,
    required this.weight,
    required this.activityLevel,
    required this.somatotype,
    required this.bmi,
    required this.bmr,
    required this.tdee,
    this.createdAt,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? gender,
    int? age,
    double? height,
    double? weight,
    String? activityLevel,
    String? somatotype,
    double? bmi,
    double? bmr,
    double? tdee,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      activityLevel: activityLevel ?? this.activityLevel,
      somatotype: somatotype ?? this.somatotype,
      bmi: bmi ?? this.bmi,
      bmr: bmr ?? this.bmr,
      tdee: tdee ?? this.tdee,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'gender': gender,
      'age': age,
      'height': height,
      'weight': weight,
      'activity_level': activityLevel,
      'somatotype': somatotype,
      'bmi': bmi,
      'bmr': bmr,
      'tdee': tdee,
      'created_at': createdAt?.toIso8601String(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String?,
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      gender: map['gender'] as String? ?? '',
      age: map['age'] as int? ?? 0,
      height: (map['height'] as num? ?? 0.0).toDouble(),
      weight: (map['weight'] as num? ?? 0.0).toDouble(),
      activityLevel: map['activity_level'] as String? ?? '',
      somatotype: map['somatotype'] as String? ?? '',
      bmi: (map['bmi'] as num? ?? 0.0).toDouble(),
      bmr: (map['bmr'] as num? ?? 0.0).toDouble(),
      tdee: (map['tdee'] as num? ?? 0.0).toDouble(),
      createdAt: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() => toMap();
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      UserModel.fromMap(json);

  @override
  String toString() =>
      'UserModel(name: $name, bmi: $bmi, bmr: $bmr, tdee: $tdee)';
}
