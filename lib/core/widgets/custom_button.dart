import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

import '../theme_manager/color_pallete.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.buttonColor=ColorPallete.yellowColor,
    required this.onTap,
    required this.child
  });

  final Color buttonColor;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14),
        width: double.infinity,
        decoration: BoxDecoration(color: buttonColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 2, color: ColorPallete.yellowColor),
        ),
        child: Center(child: child,),
      ),
    );
  }
}
