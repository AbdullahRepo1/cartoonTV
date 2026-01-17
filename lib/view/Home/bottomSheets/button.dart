
import 'package:flutter/material.dart';

import '../../themes/colors.dart';

class ConfirmAction extends StatelessWidget {
  final String name;
  final Function action;
  final Color color;
  const ConfirmAction({super.key,required this.action,required this.name,required this.color});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: (){
      action();
    },
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll<Color>(color),
        shape: WidgetStatePropertyAll<OutlinedBorder>(BeveledRectangleBorder(borderRadius: BorderRadius.circular(5)))

      ),
      child:Text(name,
        style: const TextStyle(
          color: AppColors.textAndIconColor
        ),
      ),
    );
  }

}
