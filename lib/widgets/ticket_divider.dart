import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_styles.dart';
import 'package:ticket_app/widgets/layout_builder_widget.dart';

class TicketDivider extends StatelessWidget {
  final Color dashColor;
  const TicketDivider({super.key, this.dashColor = Colors.white});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 20,
          width: 10,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Styles.bgColor,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: AppLayoutBuilderWidget(
              color: dashColor,
              sections: 10,
              width: 5,
            ),
          ),
        ),
        SizedBox(
          height: 20,
          width: 10,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Styles.bgColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}