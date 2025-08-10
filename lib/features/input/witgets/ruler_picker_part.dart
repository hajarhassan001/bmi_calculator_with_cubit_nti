import 'dart:math' as math;
import 'package:bmi_calculator_nti/core/app_colors.dart';
import 'package:bmi_calculator_nti/core/text_style.dart';
import 'package:bmi_calculator_nti/features/input/cubit/cubit/input_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ruler_picker/flutter_ruler_picker.dart';

class RulerPickerPart extends StatelessWidget {
  final List<RulerRange> ranges = const [
    RulerRange(begin: 0, end: 10, scale: 0.1),
    RulerRange(begin: 10, end: 100, scale: 1),
    RulerRange(begin: 100, end: 210, scale: 1),
  ];

  const RulerPickerPart({super.key});

  @override
  Widget build(BuildContext context) {
    double appHeight = MediaQuery.of(context).size.height;
    double appWidth = MediaQuery.of(context).size.width;

    return Container(
      width: appWidth * (364 / 390),
      height: appHeight * (202 / 844),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 212, 212, 212),
            blurRadius: 1,
            offset: Offset(0, 0),
            spreadRadius: 0.5,
          ),
        ],
        color: AppColors.pinkContainerColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: BlocBuilder<InputCubit, InputState>(
          builder: (context, state) {
            final cubit = context.read<InputCubit>();
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Text("Height (cm)", style: TextStyleApp.greyBold24),
                Text(
                  state.height.toStringAsFixed(1),
                  style: const TextStyle(
                    color: AppColors.socandaryColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 48,
                  ),
                ),
                Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.rotationX(math.pi),
                  child: RulerPicker(
                    marker: Column(
                      children: [
                        Container(
                          width: appWidth * (7 / 390),
                          height: appHeight * (30 / 844),
                          color: AppColors.socandaryColor,
                        ),
                        Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationX(math.pi),
                          child: Icon(
                            Icons.arrow_drop_down_rounded,
                            size: 50,
                            color: AppColors.socandaryColor,
                          ),
                        ),
                      ],
                    ),
                    rulerBackgroundColor: AppColors.pinkContainerColor,
                    controller: cubit.rulerPickerController,
                    onBuildRulerScaleText: (index, value) {
                      return "";
                    },
                    ranges: ranges,
                    scaleLineStyleList: [
                      ScaleLineStyle(
                        color: Colors.grey,
                        width: appWidth * (1.5 / 390),
                        height: appHeight * (40 / 844),
                        scale: 0,
                      ),
                      ScaleLineStyle(
                        color: Colors.grey,
                        width: appWidth * (1 / 390),
                        height: appHeight * (25 / 844),
                        scale: 5,
                      ),
                      ScaleLineStyle(
                        color: Colors.grey,
                        width: appWidth * (1 / 390),
                        height: appHeight * (15 / 844),
                        scale: -1,
                      ),
                    ],
                    onValueChanged: (value) {
                      cubit.updateHeight(value);
                    },
                    width: MediaQuery.of(context).size.width,
                    height: appHeight * (80 / 844),
                    rulerMarginTop: 8,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
