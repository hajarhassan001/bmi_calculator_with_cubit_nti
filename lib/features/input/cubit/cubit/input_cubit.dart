import 'package:bloc/bloc.dart';
import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/features/input/witgets/show_bmi_result_dialog_part.dart';
import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';

part 'input_state.dart';

class InputCubit extends Cubit<InputState> {
  InputCubit() : super(InputState());
  final RulerPickerController rulerPickerController = RulerPickerController(
    value: 150,
  );

  void selectGender(String gender) {
    emit(state.copyWith(gender: gender));
  }

  void updateHeight(num newHeight) {
    emit(state.copyWith(height: newHeight));
  }

  void increaseWeight() {
    emit(state.copyWith(weight: state.weight + 1));
  }

  void decreaseWeight() {
    emit(state.copyWith(weight: state.weight - 1));
  }

  void increaseAge() {
    emit(state.copyWith(age: state.age + 1));
  }

  void decreaseAge() {
    emit(state.copyWith(age: state.age - 1));
  }

  void calculateBmiAndShowDialog(BuildContext context) {
    final bmi = state.weight / ((state.height / 100) * (state.height / 100));

    String status;
    Color statusColor;

    if (bmi < 18.5) {
      status = "Underweight";
      statusColor = Colors.blue;
    } else if (bmi < 25) {
      status = "Normal";
      statusColor = Colors.green;
    } else if (bmi < 30) {
      status = "Overweight";
      statusColor = Colors.orange;
    } else {
      status = "Obese";
      statusColor = Colors.red;
    }

    emit(state.copyWith(bmi: bmi, status: status, statusColor: statusColor));

    showDialog(context: context, builder: (_) => BmiResultDialog(state: state));
  }
}
