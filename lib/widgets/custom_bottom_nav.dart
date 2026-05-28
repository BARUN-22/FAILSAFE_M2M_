import 'package:flutter/material.dart';
import '../utils/colors.dart';

class CustomBottomNav extends StatelessWidget {

  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      margin: const EdgeInsets.all(20),

      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        color: AppColors.white,

        borderRadius: BorderRadius.circular(30),

        boxShadow: [

          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceAround,

        children: [

          navItem(Icons.home, 0),

          navItem(Icons.contacts, 1),

          navItem(
              Icons.chat_bubble_outline,
              2,
          ),

          navItem(
              Icons.map_outlined,
              3,
          ),

          navItem(
              Icons.person_outline,
              4,
          ),
        ],
      ),
    );
  }

  Widget navItem(
      IconData icon,
      int index,
      ) {

    bool isSelected =
        currentIndex == index;

    return GestureDetector(

      onTap: () => onTap(index),

      child: AnimatedContainer(

        duration:
        const Duration(milliseconds: 300),

        padding: const EdgeInsets.all(12),

        decoration: BoxDecoration(

          color: isSelected
              ? AppColors.black
              : Colors.transparent,

          shape: BoxShape.circle,
        ),

        child: Icon(
          icon,

          color: isSelected
              ? AppColors.white
              : AppColors.grey,

          size: 28,
        ),
      ),
    );
  }
}