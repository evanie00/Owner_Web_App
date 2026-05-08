import 'package:enayah_project/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CategorySelector extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CategorySelector({
    super.key,
    required this.onCategorySelected,
  });

  @override
  State<CategorySelector> createState() =>
      _CategorySelectorState();
}

class _CategorySelectorState
    extends State<CategorySelector> {

  int selectedIndex = 0;

  final List<String> categories = [
    'الكل',
    'العناية بالوجه',
    'السيرومات',
    'منظفات البشرة',
    'العناية بالجسم',
    'العناية بالشعر',
    'العناية باليدين والأظافر',
    'العناية بالشفاه',
    'العناية بالقدمين',
    'واقي الشمس',
    'منتجات التقشير',
  ];

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 52,

      child: ListView.builder(
        scrollDirection: Axis.horizontal,

        physics: const BouncingScrollPhysics(),

        itemCount: categories.length,

        itemBuilder: (context, index) {

          final bool isSelected =
              selectedIndex == index;

          return GestureDetector(
            onTap: () {

              setState(() {
                selectedIndex = index;
              });

              widget.onCategorySelected(
                categories[index],
              );
            },

            child: AnimatedContainer(
              duration: const Duration(
                milliseconds: 250,
              ),

              margin: const EdgeInsets.symmetric(
                horizontal: 6,
              ),

              padding:
              const EdgeInsets.symmetric(
                horizontal: 22,
                vertical: 12,
              ),

              decoration: BoxDecoration(

                gradient: isSelected
                    ? const LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primaryDark,
                  ],
                )
                    : null,

                color: isSelected
                    ? null
                    : AppColors.white,

                borderRadius:
                BorderRadius.circular(18),

                border: Border.all(
                  color: isSelected
                      ? Colors.transparent
                      : AppColors.grey200,
                ),

                boxShadow: [
                  if (isSelected)
                    BoxShadow(
                      color: AppColors.primary
                          .withOpacity(0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),

              child: Center(
                child: Text(
                  categories[index],

                  style: TextStyle(
                    color: isSelected
                        ? AppColors.white
                        : AppColors.textSecondary,

                    fontWeight: FontWeight.w600,

                    fontSize: 15,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}