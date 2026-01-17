import 'package:flutter/material.dart';
import '../themes/colors.dart';
import '../themes/textStyle.dart';

class ErrorButtonAction extends StatelessWidget {
  const ErrorButtonAction({super.key,required this.action,required this.placeHolder});
final Function action;
final String placeHolder;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: ElevatedButton(
        onPressed:(){
         action();
        },
        style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.edgesColor,
          shape:RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)
          ),
        ),
        child: Text(placeHolder,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          fontSize: AppTextStyle.carouselTextSize,
          // fontFamily: AppTextStyle.appFamily,
          color: Colors.white

        ),
        ),
      ),
    );
  }
}
