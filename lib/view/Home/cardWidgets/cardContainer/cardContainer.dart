import 'package:flutter/material.dart';

class CardContainer extends StatelessWidget {
  final Widget child;
  final double height;
  final double startMargin;
  final double topPadding;
  const CardContainer({super.key,required this.child,required this.height,required this.startMargin,required this.topPadding});
  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: EdgeInsets.only(right: startMargin,),
    padding: EdgeInsets.only(top:topPadding),
    //alignment: Alignment.center,
    height: height,
    child: child,
    // decoration: BoxDecoration(
    //   color: Colors.grey.shade300,
    //   // borderRadius: BorderRadius.all(Radius.circular(20)),
    //   boxShadow: [
    //     BoxShadow(
    //         color: Colors.grey.shade600,
    //         spreadRadius: 1,
    //         blurRadius: 10,
    //         blurStyle: BlurStyle.solid
    //     )
    //   ],
    //
    );
  }
}
