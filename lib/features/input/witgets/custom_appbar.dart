import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/core/text_style.dart';
import 'package:flutter/material.dart';

class CustomAppbar extends StatelessWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    double appheight = MediaQuery.of(context).size.height;

    return Center(
      child: Padding(
        padding: EdgeInsets.only(top: appheight * (20 / 844)),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'BMI ',
                style: TextStyleApp.greenBold30.copyWith(
                  color: AppColors.socandaryColor,
                ),
              ),
              TextSpan(text: 'Calculator', style: TextStyleApp.greenBold30),
            ],
          ),
        ),
      ),
    );
  }
}
