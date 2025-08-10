import 'package:bmi_calculator_nti/features/input/cubit/cubit/input_cubit.dart';
import 'package:bmi_calculator_nti/features/input/screens/gander_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => InputCubit(),
        child: MaterialApp(home: GanderScreen()),
      ),
    );
  }
}
