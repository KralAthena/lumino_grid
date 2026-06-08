import 'package:flutter/material.dart';

class NeonText extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;

  const NeonText({
    super.key,
    required this.text,
    required this.color,
    this.fontSize = 16,
    this.fontWeight,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,

        shadows: [
          Shadow(
            color: color.withValues(alpha: 0.7),
            blurRadius: 12,
            offset: const Offset(0, 0),
          ),
        ],
      ),
    );
  }
}
