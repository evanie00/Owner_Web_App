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
      elevation: 15,
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.primary,
      unselectedLabelStyle: AppTextStyles.navUnselected,
      selectedLabelStyle: AppTextStyles.navSelected,
      iconSize: 32,
      items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: "الرئيسية"),
          //BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Menu"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: "المفضلة"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "سلتي"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "الملف الشخصي"),
          
      ],
      
    ); // ✔️ هنا المهمة
  }
}
