import 'package:enayah_project/core/theme/app_colors.dart';
import 'package:enayah_project/core/theme/app_txt_styles.dart';
import 'package:flutter/material.dart';

class BottomnavigationbarWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomnavigationbarWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
       type: BottomNavigationBarType.fixed,
      elevation: 10,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primary,
      unselectedLabelStyle: AppTextStyles.smallButtonText,
      selectedLabelStyle: AppTextStyles.smallButtonText,
      items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "Home"),
          //BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Menu"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "Favorites"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
          
      ],
      
    ); // ✔️ هنا المهمة
  }
}
