import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_styles.dart';

class AppColumnLayout extends StatelessWidget {
  final String firstText;
  final String secondText;
  final CrossAxisAlignment alignment;
  final bool isWhite;

  const AppColumnLayout({
    super.key,
    required this.firstText,
    required this.secondText,
    required this.alignment,
    this.isWhite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          firstText,
          style: Styles.headLineStyle3
              .copyWith(color: isWhite ? Colors.black : Colors.white),
        ),
        const SizedBox(height: 5),
        Text(
          secondText,
          style: isWhite
              ? Styles.headLineStyle4
              : Styles.headLineStyle4.copyWith(color: Colors.white),
        ),
      ],
    );
  }
}