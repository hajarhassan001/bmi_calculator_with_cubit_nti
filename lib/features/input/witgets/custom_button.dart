import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/core/text_style.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTop;
  final String title;
  const CustomButton({super.key, required this.onTop, required this.title});

  @override
  Widget build(BuildContext context) {
    double appwidth = MediaQuery.of(context).size.width;
    double appheight = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: onTop,
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 212, 212, 212), // لون الشادو
              blurRadius: 1, // درجة التمويه
              offset: Offset(0, 0), // اتجاه الشادو (يمين/تحت)
              spreadRadius: 0.5, // مدى انتشار الشادو
            ),
          ],
          borderRadius: BorderRadius.circular(30),
          color: AppColors.praimaryColor,
        ),
        height: appheight * (70 / 844),
        width: appwidth * (350 / 390),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyleApp.greenBold30.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
