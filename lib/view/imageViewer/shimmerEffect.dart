import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerEffect extends StatelessWidget {
  final Function event;
  const ShimmerEffect({super.key,required this.event});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor:Colors.grey.withAlpha(20),
      highlightColor:  Colors.white.withOpacity(0.9),
      direction: ShimmerDirection.rtl,
      period: const Duration(seconds:3 ),
      loop: 10,
      enabled: true,
      child: Material(
        child: GestureDetector(
          onTap: (){
            event();
          },
        ),
      ),
    );
  }
}
