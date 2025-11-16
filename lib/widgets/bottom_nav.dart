import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int activeIndex;

  const BottomNav({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      // ⬅️ FIX MENCEGAH OVERFLOW
      top: false,
      child: Container(
        height: 70,
        padding: const EdgeInsets.symmetric(horizontal: 30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              offset: const Offset(0, -3),
              color: Colors.black12,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _navItem(Icons.home, 0),
            _navItem(Icons.credit_card, 1),
            _navItem(Icons.show_chart, 2),
            _navItem(Icons.person, 3),
          ],
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, int index) {
    final isActive = index == activeIndex;

    return GestureDetector(
      onTap: () {
        // TODO: Nanti isi navigator
        debugPrint("NAV → $index");
      },
      child: Icon(icon, size: 28, color: isActive ? Colors.blue : Colors.grey),
    );
  }
}
