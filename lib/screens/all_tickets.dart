import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_info_list.dart';
import 'package:ticket_app/utils/app_routes.dart';
import 'package:ticket_app/utils/app_styles.dart';
import 'package:ticket_app/widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Styles.bgColor,
      appBar: AppBar(
        title: const Text("All Tickets"),
        backgroundColor: Styles.bgColor,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: ticketList.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.ticketScreen,
                arguments: {"index": index},
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 20),
              child: TicketView(
                ticket: ticketList[index],
                wholeScreen: true,
              ),
            ),
          );
        },
      ),
    );
  }
}