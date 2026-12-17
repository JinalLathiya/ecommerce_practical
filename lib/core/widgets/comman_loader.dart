import 'package:ecommerce_practical/core/utils/app_color.dart';
import 'package:flutter/material.dart';

class CommonLoader extends StatelessWidget {
  final double size;
  final double strokeWidth;
  final Color? color;

  const CommonLoader({super.key, this.size = 30, this.strokeWidth = 3, this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: size,
        width: size,
        child: CircularProgressIndicator(strokeWidth: strokeWidth, color: color ?? AppColors.primary),
      ),
    );
  }
}
