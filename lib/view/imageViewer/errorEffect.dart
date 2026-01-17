
import 'package:flutter/material.dart';
import '../themes/colors.dart';


class ErrorImage extends StatelessWidget {
  final Function event;
  const ErrorImage({super.key,required this.event});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
       color: Colors.purple[800],
        child: const Center(
          child: Icon(Icons.broken_image,
            color: AppColors.selectedPageIconColor,
          )
        ),
      ),
      onTap: (){
        event();
      },
    );
  }
}
