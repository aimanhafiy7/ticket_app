import 'package:barcode_widget/barcode_widget.dart';
import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_info_list.dart';
import 'package:ticket_app/utils/app_media.dart';
import 'package:ticket_app/utils/app_styles.dart';
import 'package:ticket_app/widgets/app_column_layout.dart';
import 'package:ticket_app/widgets/app_ticket_tabs.dart';
import 'package:ticket_app/widgets/layout_builder_widget.dart';
import 'package:ticket_app/widgets/ticket_view.dart';

class TicketScreen extends StatefulWidget {
  const TicketScreen({super.key});

  @override
  State<TicketScreen> createState() => _TicketScreenState();
}

class _TicketScreenState extends State<TicketScreen> {
  int ticketIndex = 0;
  bool showUpcoming = true;

  @override
  void didChangeDependencies() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map && args["index"] is int) {
      ticketIndex = args["index"] as int;
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final list = showUpcoming ? ticketList : previousTicketList;
    final ticket = list[ticketIndex % list.length];
    return Scaffold(
      backgroundColor: Styles.bgColor,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 40),
          if (Navigator.canPop(context))
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          Text("Tickets", style: Styles.headLineStyle1),
          const SizedBox(height: 20),
          AppTicketTabs(
            firstTab: "Upcoming",
            secondTab: "Previous",
            onChanged: (index) {
              setState(() {
                showUpcoming = index == 0;
              });
            },
          ),
          const SizedBox(height: 20),
          TicketView(ticket: ticket, wholeScreen: true, joinBelow: true),
          // Passenger details
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppColumnLayout(
                      firstText: "Flutter DB",
                      secondText: "Passenger",
                      alignment: CrossAxisAlignment.start,
                      isWhite: true,
                    ),
                    AppColumnLayout(
                      firstText: "A12345678",
                      secondText: "Passport",
                      alignment: CrossAxisAlignment.end,
                      isWhite: true,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                AppLayoutBuilderWidget(
                  color: Colors.grey.shade300,
                  sections: 15,
                ),
                const SizedBox(height: 20),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppColumnLayout(
                      firstText: "0055 444 77147",
                      secondText: "Number of E-ticket",
                      alignment: CrossAxisAlignment.start,
                      isWhite: true,
                    ),
                    AppColumnLayout(
                      firstText: "B2SG28",
                      secondText: "Booking code",
                      alignment: CrossAxisAlignment.end,
                      isWhite: true,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                AppLayoutBuilderWidget(
                  color: Colors.grey.shade300,
                  sections: 15,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(AppMedia.visa, height: 22),
                            Text(
                              " *** 2462",
                              style: Styles.headLineStyle3
                                  .copyWith(color: Colors.black),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text("Payment method", style: Styles.headLineStyle4),
                      ],
                    ),
                    AppColumnLayout(
                      firstText:
                      "RM ${(ticket['price'] as double).toStringAsFixed(2)}",
                      secondText: "Price",
                      alignment: CrossAxisAlignment.end,
                      isWhite: true,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Barcode
          Container(
            padding: const EdgeInsets.only(left: 15, right: 15, bottom: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(21),
                bottomRight: Radius.circular(21),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: BarcodeWidget(
                barcode: Barcode.code128(),
                data: "https://github.com/aimanhafiy7",
                drawText: false,
                color: Styles.textColor,
                width: double.infinity,
                height: 70,
              ),
            ),
          ),
          const SizedBox(height: 20),
          TicketView(ticket: list[0], wholeScreen: true, isWhite: true),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}