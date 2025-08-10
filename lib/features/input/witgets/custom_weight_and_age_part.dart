import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/core/text_style.dart' show TextStyleApp;
import 'package:flutter/material.dart';

class CustomWeightAndAgePart extends StatelessWidget {
  final String title;
  final int weightOrAge;
  final VoidCallback add;
  final VoidCallback remove;

  const CustomWeightAndAgePart({
    super.key,
    required this.title,
    required this.weightOrAge,
    required this.add,
    required this.remove,
  });

  @override
  Widget build(BuildContext context) {
    double appHeight = MediaQuery.of(context).size.height;
    double appWidth = MediaQuery.of(context).size.width;

    return Container(
      width: appWidth * (170 / 390),
      height: appHeight * (184 / 844),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 212, 212, 212), // لون الشادو
            blurRadius: 1, // درجة التمويه
            offset: Offset(0, 0), // اتجاه الشادو (يمين/تحت)
            spreadRadius: 0.5, // مدى انتشار الشادو
          ),
        ],
        color: AppColors.pinkContainerColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(title, style: TextStyleApp.greyBold24),
          Text(
            '$weightOrAge',
            style: TextStyleApp.greenBold30.copyWith(
              color: AppColors.socandaryColor,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: remove,
                child: Container(
                  height: appHeight * (40 / 844),
                  width: appWidth * (40 / 390),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromARGB(
                          255,
                          212,
                          212,
                          212,
                        ), // لون الشادو
                        blurRadius: 1, // درجة التمويه
                        offset: Offset(0, 0), // اتجاه الشادو (يمين/تحت)
                        spreadRadius: 0.5, // مدى انتشار الشادو
                      ),
                    ],
                    borderRadius: BorderRadius.circular(appWidth * (40 / 390)),
                    color: Colors.white,
                  ),
                  child: Icon(Icons.remove, color: AppColors.socandaryColor),
                ),
              ),
              GestureDetector(
                onTap: add,
                child: Container(
                  height: appHeight * (40 / 844),
                  width: appWidth * (40 / 390),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Icon(Icons.add, color: AppColors.socandaryColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
