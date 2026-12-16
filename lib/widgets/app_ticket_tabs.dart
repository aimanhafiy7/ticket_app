import 'package:flutter/material.dart';
import 'package:ticket_app/utils/app_styles.dart';

class AppTicketTabs extends StatefulWidget {
  final String firstTab;
  final String secondTab;
  final ValueChanged<int>? onChanged;
  const AppTicketTabs({
    super.key,
    required this.firstTab,
    required this.secondTab,
    this.onChanged,
  });

  @override
  State<AppTicketTabs> createState() => _AppTicketTabsState();
}

class _AppTicketTabsState extends State<AppTicketTabs> {
  int selected = 0;

  Widget _tab(String text, int index, bool isLeft) {
    final width = MediaQuery.of(context).size.width;
    final bool active = selected == index;
    return GestureDetector(
      onTap: () {
        setState(() => selected = index);
        widget.onChanged?.call(index);
      },
      child: Container(
        width: width * 0.44,
        padding: const EdgeInsets.symmetric(vertical: 7),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Text(
            text,
            style: Styles.textStyle.copyWith(
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Container(
        padding: const EdgeInsets.all(3.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: const Color(0xFFF4F6FD),
        ),
        child: Row(
          children: [
            _tab(widget.firstTab, 0, true),
            _tab(widget.secondTab, 1, false),
          ],
        ),
      ),
    );
  }
}