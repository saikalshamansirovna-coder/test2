import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

enum ButtonKind { digit, function, operator }

class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    super.key,
    required this.label,
    required this.kind,
    required this.size,
    required this.onTap,
    this.wide = false,
    this.selected = false,
    this.gap = 12,
  });

  final String label;
  final ButtonKind kind;
  final double size;
  final double gap;
  final VoidCallback onTap;
  final bool wide;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    switch (kind) {
      case ButtonKind.digit:
        bg = AppColors.digit;
        fg = Colors.white;
      case ButtonKind.function:
        bg = AppColors.function;
        fg = Colors.black;
      case ButtonKind.operator:
        bg = selected ? Colors.white : AppColors.operator;
        fg = selected ? AppColors.operator : Colors.white;
    }

    return SizedBox(
      width: wide ? size * 2 + gap : size,
      height: size,
      child: Material(
        color: bg,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Align(
            alignment: wide ? Alignment.centerLeft : Alignment.center,
            child: Padding(
              padding: EdgeInsets.only(left: wide ? size * 0.38 : 0),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: size * 0.42,
                  fontWeight: FontWeight.w400,
                  color: fg,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
