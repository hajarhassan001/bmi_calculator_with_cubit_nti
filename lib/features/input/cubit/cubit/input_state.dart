part of 'input_cubit.dart';

@immutable
class InputState extends Equatable {
  final String gender;

  final num height;

  final int weight;
  final int age;
  final double bmi;
  final String status;
  final Color statusColor;

  const InputState({
    this.gender = '',
    this.height = 150,
    this.weight = 50,
    this.age = 20,
    this.bmi = 0,
    this.status = '',
    this.statusColor = AppColors.praimaryColor,
  });

  InputState copyWith({
    String? gender,
    num? height,
    int? weight,
    int? age,
    double? bmi,
    String? status,
    Color? statusColor,
  }) {
    return InputState(
      gender: gender ?? this.gender,
      height: height ?? this.height,

      weight: weight ?? this.weight,
      age: age ?? this.age,
      bmi: bmi ?? this.bmi,
      status: status ?? this.status,
      statusColor: statusColor ?? this.statusColor,
    );
  }

  @override
  List<Object?> get props => [
    gender,
    height,
    weight,
    age,
    bmi,
    status,
    statusColor,
  ];
}
