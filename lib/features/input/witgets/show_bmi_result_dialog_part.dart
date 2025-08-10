import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/features/input/cubit/cubit/input_cubit.dart';
import 'package:flutter/material.dart';

class BmiResultDialog extends StatelessWidget {
  final InputState state;

  const BmiResultDialog({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    double appHeight = MediaQuery.of(context).size.height;
    double appWidth = MediaQuery.of(context).size.width;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(appWidth * (16 / 390)),
      ),
      backgroundColor: const Color(0xFFF2F8F2),
      child: Padding(
        padding: EdgeInsets.all(appWidth * (20 / 390)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Your BMI:",
              style: TextStyle(
                fontSize: appWidth * (18 / 390),
                color: Colors.black54,
              ),
            ),
            SizedBox(height: appHeight * (8 / 844)),
            Text(
              state.bmi.toStringAsFixed(1),
              style: TextStyle(
                fontSize: appWidth * (48 / 390),
                fontWeight: FontWeight.bold,
                color: state.statusColor,
              ),
            ),
            SizedBox(height: appHeight * (4 / 844)),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: appWidth * (10 / 390),
                vertical: appHeight * (4 / 844),
              ),
              decoration: BoxDecoration(
                color: state.statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(appWidth * (10 / 390)),
              ),
              child: Text(
                state.status,
                style: TextStyle(
                  fontSize: appWidth * (12 / 390),
                  color: state.statusColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            SizedBox(height: appHeight * (16 / 844)),
            const Divider(),
            SizedBox(height: appHeight * (8 / 844)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _infoItem(
                  "${state.weight} kg",
                  "Weight",
                  appWidth,
                  appHeight,
                ),
                _infoItem(
                  "${state.height.toStringAsFixed(0)} cm",
                  "Height",
                  appWidth,
                  appHeight,
                ),
                _infoItem("${state.age}", "Age", appWidth, appHeight),
                _infoItem(state.gender, "Gender", appWidth, appHeight),
              ],
            ),
            SizedBox(height: appHeight * (16 / 844)),
            Text(
              "Healthy weight for the height:",
              style: TextStyle(
                fontSize: appWidth * (14 / 390),
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: appHeight * (4 / 844)),
            Text(
              "${(state.height - 116) * 0.9} kg - ${(state.height - 100) * 0.9} kg",
              style: TextStyle(
                fontSize: appWidth * (14 / 390),
                fontWeight: FontWeight.bold,
                color: state.statusColor,
              ),
            ),
            SizedBox(height: appHeight * (20 / 844)),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: ElevatedButton.styleFrom(
                backgroundColor: state.statusColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(appWidth * (8 / 390)),
                ),
                minimumSize: Size(double.infinity, appHeight * (48 / 844)),
              ),
              child: Text(
                "Close",
                style: TextStyle(
                  fontSize: appWidth * (16 / 390),
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoItem(
    String value,
    String label,
    double appWidth,
    double appHeight,
  ) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: appWidth * (16 / 390),
            fontWeight: FontWeight.bold,
            color: AppColors.praimaryColor,
          ),
        ),
        SizedBox(height: appHeight * (4 / 390)),
        Text(
          label,
          style: TextStyle(fontSize: appWidth * (12 / 390), color: Colors.grey),
        ),
      ],
    );
  }
}
