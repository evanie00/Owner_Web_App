import 'package:enayah_project/core/theme/app_colors.dart';
import 'package:enayah_project/features/cart/screens/detail_screen.dart';
import 'package:enayah_project/features/products/models/product_model.dart';
import 'package:enayah_project/features/products/services/product_local_service.dart';
import 'package:flutter/material.dart';

class VProductCard extends StatefulWidget {

  final ProductModel product;

  const VProductCard({
    super.key,
    required this.product,
  });

  @override
  State<VProductCard> createState() =>
      _VProductCardState();
}

class _VProductCardState
    extends State<VProductCard> {

  final ProductLocalService
  productLocalService =
  ProductLocalService();

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(
              productItems: widget.product,
            ),
          ),
        );
      },

      child: Container(

        decoration: BoxDecoration(
          color: AppColors.cardBackground,

          borderRadius:
          BorderRadius.circular(24),

          border: Border.all(
            color: AppColors.grey100,
          ),

          boxShadow: [
            BoxShadow(
              color:
              AppColors.primary.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            /// Image
            Expanded(
              flex: 6,

              child: Stack(
                children: [

                  Hero(
                    tag: widget.product.id ?? "",

                    child: ClipRRect(
                      borderRadius:
                      const BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),

                      child: Image.network(
                        widget.product.imageUrl,

                        width: double.infinity,
                        height: double.infinity,

                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  /// Favorite
                  Positioned(
                    top: 10,
                    left: 10,

                    child: GestureDetector(
                      onTap: () async {

                        int newStatus =
                        widget.product.islike == 1
                            ? 0
                            : 1;

                        await productLocalService
                            .updateLikeStatus(
                          widget.product.id!,
                          newStatus == 1,
                        );

                        setState(() {
                          widget.product.islike =
                              newStatus;
                        });
                      },

                      child: AnimatedContainer(
                        duration:
                        const Duration(
                          milliseconds: 200,
                        ),

                        padding:
                        const EdgeInsets.all(8),

                        decoration: BoxDecoration(
                          color:
                          AppColors.white
                              .withOpacity(0.95),

                          shape: BoxShape.circle,
                        ),

                        child: Icon(
                          widget.product.islike == 1
                              ? Icons.favorite
                              : Icons.favorite_border,

                          color:
                          widget.product.islike == 1
                              ? Colors.red
                              : AppColors.grey400,

                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            /// Details
            Expanded(
              flex: 4,

              child: Padding(
                padding: const EdgeInsets.all(12),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      widget.product.name,

                      maxLines: 1,

                      overflow:
                      TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight:
                        FontWeight.bold,

                        color:
                        AppColors.textPrimary,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,

                      children: [

                        Text(
                          "${widget.product.price} ر.س",

                          style:
                          const TextStyle(
                            color:
                            AppColors.primaryDark,

                            fontWeight:
                            FontWeight.bold,

                            fontSize: 16,
                          ),
                        ),

                        Container(
                          padding:
                          const EdgeInsets.all(8),

                          decoration: BoxDecoration(

                            gradient:
                            const LinearGradient(
                              colors: [
                                AppColors.primary,
                                AppColors.primaryDark,
                              ],
                            ),

                            borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                          ),

                          child: const Icon(
                            Icons.arrow_forward_ios_rounded,
                            color:
                            AppColors.white,

                            size: 16,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}