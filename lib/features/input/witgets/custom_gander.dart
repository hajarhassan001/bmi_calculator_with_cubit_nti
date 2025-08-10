import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/core/text_style.dart';
import 'package:flutter/material.dart';

class CustomGander extends StatelessWidget {
  final String image;
  final String title;
  final bool isSelelcted;
  final TextStyle? color;

  final Function onTop;

  const CustomGander({
    this.color,
    super.key,
    required this.title,
    required this.isSelelcted,
    required this.onTop,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    double appHeight = MediaQuery.of(context).size.height;
    double appWidth = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () => onTop(),
      child: Container(
        margin: EdgeInsets.only(
          right: appWidth * (10 / 390),
          left: appWidth * (10 / 390),
        ),

        height: appHeight * (180 / 844),
        width: double.infinity,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 212, 212, 212), // لون الشادو
              blurRadius: 1, // درجة التمويه
              offset: Offset(0, 0), // اتجاه الشادو (يمين/تحت)
              spreadRadius: 0.5, // مدى انتشار الشادو
            ),
          ],
          color:
              isSelelcted
                  ? Color(0xFFA5D6A7)
                  : (title == "Female"
                      ? AppColors.pinkContainerColor
                      : AppColors.skyBlueContainerColor),
          borderRadius: BorderRadius.circular(appWidth * (12 / 390)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              title,
              style:
                  title == "Female"
                      ? TextStyleApp.greenBold30.copyWith(
                        color: AppColors.socandaryColor,
                      )
                      : TextStyleApp.greenBold30,
            ),
            Image.asset(image),
          ],
        ),
      ),
    );
  }
}
