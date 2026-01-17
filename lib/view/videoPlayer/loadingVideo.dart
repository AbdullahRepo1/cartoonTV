
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../themes/colors.dart';
import '../themes/textStyle.dart';

class LoadingVideoAndError extends StatelessWidget {
  final Widget child;
  final String textData;
  final Color color ;
  final bool isVisible;
  String? detailMessage;
  Widget? event;
  LoadingVideoAndError({super.key,required this.child,required this.textData,required this.color,required this.isVisible,this.detailMessage,this.event});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        child,
        const Padding(padding: EdgeInsets.only(top: 10)),
         Text(textData,
          style: TextStyle(
            color:color,
            fontFamily: AppTextStyle.headerFamily,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        Visibility(
          visible: isVisible,
          child: Text(detailMessage ?? "",
          style: const TextStyle(
              color:AppColors.selectedPageIconColor,
          ),)
        ),
        (event != null)?event!:Container(),
      ],
    );
  }
}
