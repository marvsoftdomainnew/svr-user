import 'package:flutter/material.dart';
import '../Constants/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double? width;
  final double? height;
  final double borderRadius;
  final Color backgroundColor;
  final Color textColor;
  final double fontSize;
  final double elevation;
  final EdgeInsetsGeometry padding;
  final bool expandToFullWidth;
  final Widget? child;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.width,
    this.height = 48.0,
    this.borderRadius = 12.0,
    this.backgroundColor = AppColors.primary,
    this.textColor = AppColors.white,
    this.fontSize = 16,
    this.elevation = 2.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 8),
    this.expandToFullWidth = true,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(borderRadius),
      elevation: elevation,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          width: expandToFullWidth ? double.infinity : width,
          height: height,
          padding: padding,
          alignment: Alignment.center,
          child: child ??
              Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                ),
              ),
        ),
      ),
    );
  }
}