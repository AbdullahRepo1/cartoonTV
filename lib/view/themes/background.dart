
import 'package:flutter/material.dart';
import 'colors.dart';
class Background extends StatelessWidget {
  final Widget child;
  const Background({super.key,required this.child});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Container(
          decoration: const BoxDecoration(
              gradient:AppColors.backgroundColor,
          ),
          child:child,
      ),
    );
  }
}
