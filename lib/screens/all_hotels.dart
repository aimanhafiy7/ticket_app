import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_info_list.dart';
import 'package:ticket_app/utils/app_routes.dart';
import 'package:ticket_app/utils/app_styles.dart';

class AllHotels extends StatelessWidget {
  const AllHotels({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Styles.bgColor,
      appBar: AppBar(
        title: const Text("All Hotels"),
        backgroundColor: Styles.bgColor,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: hotelList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, index) {
          final hotel = hotelList[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.hotelDetail,
                arguments: {"index": index},
              );
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Styles.primaryColor,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image:
                          AssetImage("assets/images/${hotel['image']}"),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    hotel['place'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Styles.headLineStyle2
                        .copyWith(color: Styles.kakiColor, fontSize: 18),
                  ),
                  Text(
                    hotel['destination'],
                    style: Styles.headLineStyle4.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "RM${hotel['price']}/night",
                    style: Styles.headLineStyle3
                        .copyWith(color: Styles.kakiColor),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}