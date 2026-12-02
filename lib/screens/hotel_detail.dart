import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_info_list.dart';
import 'package:ticket_app/utils/app_styles.dart';

class HotelDetail extends StatefulWidget {
  const HotelDetail({super.key});

  @override
  State<HotelDetail> createState() => _HotelDetailState();
}

class _HotelDetailState extends State<HotelDetail> {
  int index = 0;
  bool isExpanded = false;

  @override
  void didChangeDependencies() {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map && args["index"] is int) {
      index = args["index"] as int;
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    final hotel = hotelList[index];
    return Scaffold(
      backgroundColor: Styles.bgColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: Styles.primaryColor,
            foregroundColor: Colors.white,
            expandedHeight: 280,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(hotel['place']),
              background: Image.asset(
                "assets/images/${hotel['image']}",
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hotel['place'], style: Styles.headLineStyle1),
                  const SizedBox(height: 6),
                  Text(
                    "${hotel['destination']}  •  RM${hotel['price']}/night",
                    style: Styles.headLineStyle3,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    hotelDescription,
                    maxLines: isExpanded ? null : 5,
                    overflow: isExpanded
                        ? TextOverflow.visible
                        : TextOverflow.ellipsis,
                    style: Styles.textStyle,
                  ),
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () => setState(() => isExpanded = !isExpanded),
                    child: Text(
                      isExpanded ? "Show less" : "Read more",
                      style: Styles.textStyle
                          .copyWith(color: Styles.primaryColor),
                    ),
                  ),
                  const SizedBox(height: 25),
                  Text("More images", style: Styles.headLineStyle2),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 160,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: hotelList.map((h) {
                        return Container(
                          width: 220,
                          margin: const EdgeInsets.only(right: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              image: AssetImage("assets/images/${h['image']}"),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}