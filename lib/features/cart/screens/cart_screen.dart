import 'package:enayah_project/features/login/screens/auth_services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:enayah_project/features/cart/models/cart_model.dart';
import 'package:enayah_project/features/cart/services/cart_service.dart';
import 'package:enayah_project/features/cart/models/order_model.dart';
import 'package:enayah_project/features/cart/services/order_service.dart';
import 'package:enayah_project/core/theme/app_colors.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  Future<List<CartModel>> _fetchCartItems() async {
    return await CartService().getCartItems();
  }

  var userID = FirebaseAuth.instance.currentUser!.uid;
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl, // 🔥 RTL كامل

      child: Scaffold(
        backgroundColor: AppColors.background,

        /// AppBar RTL
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.white,
          centerTitle: true,

          title: const Text(
            "سلة التسوق",
            style: TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),

          iconTheme: const IconThemeData(
            color: AppColors.textPrimary,
          ),
        ),

        body: FutureBuilder<List<CartModel>>(
          future: _fetchCartItems(),
          builder: (context, snapshot) {

            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text("السلة فارغة"),
              );
            }

            final cartItems = snapshot.data!;

            double totalAmount = cartItems.fold(
              0,
                  (sum, item) => sum + item.totalPrice,
            );

            return Column(
              children: [

                /// LIST RTL
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: cartItems.length,

                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(18),

                          boxShadow: const [
                            BoxShadow(
                              color: AppColors.shadow,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),

                        child: Row(
                          children: [
                            /// Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                item.imageUrl,
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(width: 12),

                            /// Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    item.name,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(
                                    "الكمية: ${item.quantity}",
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      color: AppColors.textSecondary,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(
                                    "${item.totalPrice * item.quantity} ر.س",
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      color: AppColors.success,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: AppColors.error,
                              ),

                              onPressed: () async {
                                await CartService().removeFromCart(item.id!);
                                setState(() {});
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                /// Bottom RTL
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 10,
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      /// Total RTL
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [

                          const Text(
                            "الإجمالي",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            "$totalAmount ر.س",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      /// Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryDark,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          onPressed: () async {

                            final order = OrderModel(
                              orderId: "",
                              userId: userID,
                              items: cartItems,
                              totalPrice: totalAmount,
                              timestamp: DateTime.now(),
                            );

                            await OrderService().placeOrder(order);

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("تم تأكيد الطلب 🎉"),
                              ),
                            );
                          },

                          child: const Text(
                            "إتمام الطلب",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}