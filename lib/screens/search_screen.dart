import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_media.dart';
import 'package:ticket_app/utils/app_routes.dart';
import 'package:ticket_app/utils/app_styles.dart';
import 'package:ticket_app/widgets/app_double_text.dart';
import 'package:ticket_app/widgets/app_icon_text.dart';
import 'package:ticket_app/widgets/app_ticket_tabs.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  bool isHotels = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Styles.bgColor,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 40),
          Text(
            "What are\nyou looking for?",
            style: Styles.headLineStyle1.copyWith(fontSize: 35),
          ),
          const SizedBox(height: 20),
          AppTicketTabs(
            firstTab: "Airline tickets",
            secondTab: "Hotels",
            onChanged: (index) => setState(() => isHotels = index == 1),
          ),
          const SizedBox(height: 25),
          AppIconText(
            icon: isHotels
                ? Icons.location_on_outlined
                : Icons.flight_takeoff_rounded,
            text: isHotels ? "Destination" : "Departure",
          ),
          const SizedBox(height: 20),
          AppIconText(
            icon: isHotels
                ? Icons.calendar_month_outlined
                : Icons.flight_land_rounded,
            text: isHotels ? "Check-in date" : "Arrival",
          ),
          const SizedBox(height: 25),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
            decoration: BoxDecoration(
              color: const Color(0xD91130CE),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                isHotels ? "Find hotels" : "Find tickets",
                style: Styles.textStyle.copyWith(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 40),
          AppDoubleText(
            bigText: "Upcoming Flights",
            smallText: "View all",
            func: () => Navigator.pushNamed(context, AppRoutes.allTickets),
          ),
          const SizedBox(height: 15),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  height: 435,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade200,
                        blurRadius: 1,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 180,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          image: const DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(AppMedia.hotel1),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "20% discount on the early booking of this flight. Don't miss.",
                        style: Styles.headLineStyle2.copyWith(fontSize: 17),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      height: 210,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3AB8B8),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Discount\nfor survey",
                            style: Styles.headLineStyle2
                                .copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Take the survey about our services and get a discount",
                            style: Styles.headLineStyle4
                                .copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    Container(
                      width: double.infinity,
                      height: 210,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Styles.orangeColor,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Take love",
                            style: Styles.headLineStyle2.copyWith(
                              color: Colors.white,
                              fontSize: 26,
                            ),
                          ),
                          const SizedBox(height: 15),
                          const Text(
                            "😍🥰😘",
                            style: TextStyle(fontSize: 34),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}