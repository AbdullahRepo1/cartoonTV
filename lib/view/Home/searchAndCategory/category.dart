
import 'package:flutter/material.dart';
import '../../PlayList/head.dart';
import '../../themes/background.dart';

class SearchAndCategories extends StatelessWidget {
  final String name;
  final Widget child;
  final double height;
   const SearchAndCategories({super.key,required this.name,required this.child,required this.height,});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: Background(
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              HeadBar(title: name,height:height,)
            ],
            body: child
              ),
        ),
      ),
    );
  }
}
