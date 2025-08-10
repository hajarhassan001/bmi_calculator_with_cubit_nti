import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/core/text_style.dart' show TextStyleApp;
import 'package:bmi_calculator_nti/features/input/cubit/cubit/input_cubit.dart';
import 'package:bmi_calculator_nti/features/input/witgets/custom_appbar.dart';
import 'package:bmi_calculator_nti/features/input/witgets/custom_button.dart';
import 'package:bmi_calculator_nti/features/input/witgets/ruler_picker_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../witgets/custom_weight_and_age_part.dart';

class InputScreen extends StatelessWidget {
  const InputScreen({super.key});
  @override
  Widget build(BuildContext context) {
    double appheight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(appheight * (60 / 844)),
        child: CustomAppbar(),
      ),
      backgroundColor: AppColors.backgroundColor,

      body: Center(
        child: BlocBuilder<InputCubit, InputState>(
          builder: (context, state) {
            final cubit = context.read<InputCubit>();
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "Please Modify the values",
                  style: TextStyleApp.blackBold24,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CustomWeightAndAgePart(
                      title: "Weight (kg)",
                      weightOrAge: state.weight,
                      add: () {
                        cubit.increaseWeight();
                      },
                      remove: () {
                        cubit.decreaseWeight();
                      },
                    ),
                    CustomWeightAndAgePart(
                      title: "Age",
                      weightOrAge: state.age,
                      add: () {
                        cubit.increaseAge();
                      },
                      remove: () {
                        cubit.decreaseAge();
                      },
                    ),
                  ],
                ),

                RulerPickerPart(),

                CustomButton(
                  onTop: () {
                    cubit.calculateBmiAndShowDialog(context);
                  },
                  title: 'Calculate',
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
