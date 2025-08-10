import 'package:bmi_calculator_nti/core/text_style.dart';
import 'package:bmi_calculator_nti/features/input/cubit/cubit/input_cubit.dart';
import 'package:bmi_calculator_nti/features/input/screens/input_screen.dart';
import 'package:bmi_calculator_nti/features/input/witgets/custom_appbar.dart';
import 'package:bmi_calculator_nti/features/input/witgets/custom_button.dart';
import 'package:bmi_calculator_nti/features/input/witgets/custom_gander.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GanderScreen extends StatelessWidget {
  GanderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double appheight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(appheight * (60 / 844)),
        child: CustomAppbar(),
      ),
      body: Center(
        child: BlocBuilder<InputCubit, InputState>(
          builder: (context, state) {
            final cubit = context.read<InputCubit>();

            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "Please choose your gender",
                  style: TextStyleApp.blackBold24,
                ),
                CustomGander(
                  title: "Male",
                  isSelelcted: state.gender == "male",
                  onTop: () {
                    cubit.selectGender("male");
                  },
                  image: 'assets/images/male_picture.png',
                ),
                CustomGander(
                  title: "Female",
                  isSelelcted: state.gender == "female",
                  onTop: () {
                    cubit.selectGender("female");
                  },
                  image: 'assets/images/female_picture.png',
                ),
                SizedBox(height: appheight * (25 / 844)),

                CustomButton(
                  onTop: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => InputScreen()),
                    );
                  },
                  title: 'Continue',
                ),
                SizedBox(height: appheight * (50 / 844)),
              ],
            );
          },
        ),
      ),
    );
  }
}
