import 'package:flutter/material.dart';

class AppLayoutBuilderWidget extends StatelessWidget {
  final Color color;
  final int sections;
  final double width;

  const AppLayoutBuilderWidget({
    super.key,
    this.color = Colors.white,
    this.sections = 6,
    this.width = 3,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.max,
          children: List.generate(
            (constraints.constrainWidth() / sections).floor(),
                (index) => SizedBox(
              width: width,
              height: 1,
              child: DecoratedBox(decoration: BoxDecoration(color: color)),
            ),
          ),
        );
      },
    );
  }
}