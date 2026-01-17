
import 'package:flutter/material.dart';
import '../themes/colors.dart';
class WaitingIndicatorBuilder extends StatelessWidget {
   const WaitingIndicatorBuilder({super.key,});

  @override
  Widget build(BuildContext context) {
    return const Center(
     child: CircularProgressIndicator(
       color:AppColors.textAndIconColor,
     ),
    );
  }
}
// child:SpinKitCubeGrid(
// color: AppColors.textAndIconColor,
// size: 70.0,