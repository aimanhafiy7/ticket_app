import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_styles.dart';
import 'package:ticket_app/widgets/app_column_layout.dart';
import 'package:ticket_app/widgets/layout_builder_widget.dart';
import 'package:ticket_app/widgets/thick_container.dart';
import 'package:ticket_app/widgets/ticket_divider.dart';

class TicketView extends StatelessWidget {
  final Map<String, dynamic> ticket;
  final bool wholeScreen;
  final bool isWhite;
  final bool joinBelow;

  const TicketView({
    super.key,
    required this.ticket,
    this.wholeScreen = false,
    this.isWhite = false,
    this.joinBelow = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final Color textColor = isWhite ? Colors.black : Colors.white;
    final Color lineColor = isWhite ? Colors.grey.shade300 : Colors.white;
    final Color accent = isWhite ? Styles.primaryColor : Colors.white;

    return SizedBox(
      width: wholeScreen ? double.infinity : width * 0.85,
      child: Container(
        margin: EdgeInsets.only(right: wholeScreen ? 0 : 16),
        child: Column(
          children: [
            // Top (blue) part
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isWhite ? Colors.white : const Color(0xFF526799),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(21),
                  topRight: Radius.circular(21),
                ),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        ticket['from']['code'],
                        style: Styles.headLineStyle2.copyWith(color: textColor),
                      ),
                      Expanded(child: Container()),
                      ThickContainer(color: accent),
                      Expanded(
                        child: Stack(
                          children: [
                            SizedBox(
                              height: 24,
                              child: AppLayoutBuilderWidget(color: lineColor),
                            ),
                            Center(
                              child: Transform.rotate(
                                angle: 1.5,
                                child: Icon(
                                  Icons.local_airport_rounded,
                                  color: accent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ThickContainer(color: accent),
                      Expanded(child: Container()),
                      Text(
                        ticket['to']['code'],
                        style: Styles.headLineStyle2.copyWith(color: textColor),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          ticket['from']['name'],
                          style: Styles.headLineStyle4
                              .copyWith(color: textColor),
                        ),
                      ),
                      Text(
                        ticket['flying_time'],
                        style:
                        Styles.headLineStyle4.copyWith(color: textColor),
                      ),
                      Expanded(
                        child: Text(
                          ticket['to']['name'],
                          textAlign: TextAlign.end,
                          style: Styles.headLineStyle4
                              .copyWith(color: textColor),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Middle part with the cut-out circles
            Container(
              color: isWhite ? Colors.white : Styles.orangeColor,
              child: TicketDivider(dashColor: lineColor),
            ),
            // Bottom (orange) part
            Container(
              padding: const EdgeInsets.only(
                left: 16,
                top: 10,
                right: 16,
                bottom: 16,
              ),
              decoration: BoxDecoration(
                color: isWhite ? Colors.white : Styles.orangeColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(joinBelow ? 0 : 21),
                  bottomRight: Radius.circular(joinBelow ? 0 : 21),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppColumnLayout(
                    firstText: ticket['date'],
                    secondText: "Date",
                    alignment: CrossAxisAlignment.start,
                    isWhite: isWhite,
                  ),
                  AppColumnLayout(
                    firstText: ticket['departure_time'],
                    secondText: "Departure time",
                    alignment: CrossAxisAlignment.center,
                    isWhite: isWhite,
                  ),
                  AppColumnLayout(
                    firstText: ticket['number'].toString(),
                    secondText: "Number",
                    alignment: CrossAxisAlignment.end,
                    isWhite: isWhite,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}