import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../features/login/screens/login_screen.dart';

class CustomHeader extends StatelessWidget {

  final Function(String)? onSearch;

  const CustomHeader({
    super.key,
    this.onSearch,
  });

  Future<void> _logout(BuildContext context) async {

    await FirebaseAuth.instance.signOut();

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Directionality(
      textDirection: TextDirection.rtl,

      child: Container(
        padding: const EdgeInsets.only(
          top: 50,
          left: 20,
          right: 20,
          bottom: 20,
        ),

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primaryDark,
            ],

            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),

          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            /// Top Row
            Row(
              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                const Text(
                  "الرئيسية",

                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                /// Logout
                GestureDetector(
                  onTap: () => _logout(context),

                  child: Container(
                    padding:
                    const EdgeInsets.all(10),

                    decoration: BoxDecoration(
                      color: AppColors.white
                          .withOpacity(0.15),

                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.logout_rounded,
                      color: AppColors.white,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Search Bar
            Container(
              decoration: BoxDecoration(
                color:
                AppColors.white.withOpacity(0.15),

                borderRadius:
                BorderRadius.circular(30),
              ),

              child: TextField(

                onChanged: onSearch,

                style: const TextStyle(
                  color: AppColors.white,
                ),

                textDirection:
                TextDirection.rtl,

                decoration: InputDecoration(

                  hintText: "ابحث عن منتج",

                  hintStyle: TextStyle(
                    color: AppColors.white
                        .withOpacity(0.7),
                  ),

                  prefixIcon: Container(
                    margin:
                    const EdgeInsets.all(5),

                    decoration:
                    const BoxDecoration(
                      color: AppColors.accent,
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.tune,
                      color: AppColors.white,
                    ),
                  ),

                  suffixIcon: const Icon(
                    Icons.search,
                    color: AppColors.white,
                  ),

                  border: InputBorder.none,

                  contentPadding:
                  const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}