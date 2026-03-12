import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../utils/app_constants.dart';
import '../utils/app_theme.dart';
import 'loading_widgets.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: AppConstants.elevationMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          AppConstants.borderRadiusLarge,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(
          AppConstants.borderRadiusLarge,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// PRODUCT IMAGE
            AspectRatio(
              aspectRatio: 1,
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(
                    AppConstants.borderRadiusLarge,
                  ),
                ),
                child: CachedNetworkImage(
                  imageUrl: product.image,
                  fit: BoxFit.contain,
                  placeholder: (context, url) => const ImageLoadingIndicator(),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.grey200,
                    child: Icon(
                      Icons.image_not_supported,
                      size: AppConstants.placeholderIconSize,
                      color: AppColors.grey500,
                    ),
                  ),
                ),
              ),
            ),

            /// PRODUCT INFO
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(
                  AppConstants.paddingSmall,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    /// TITLE + CATEGORY
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.title,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontSize: 13),
                          maxLines:
                              AppConstants.productTitleMaxLines,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          product.category,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(fontSize: 11),
                          maxLines:
                              AppConstants.productCategoryMaxLines,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),

                    /// PRICE + CART BUTTON
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            '${AppConstants.currencySymbol}${product.price.toStringAsFixed(AppConstants.decimalPlaces)}',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: AppColors.price,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),

                        Consumer<CartProvider>(
                          builder: (context, cartProvider, child) {
                            final isInCart = cartProvider
                                .isProductInCart(product.id);

                            return IconButton(
                              icon: Icon(
                                isInCart
                                    ? Icons.check_circle
                                    : Icons.add_shopping_cart,
                                color: isInCart
                                    ? AppColors.success
                                    : Theme.of(context)
                                        .colorScheme
                                        .primary,
                              ),
                              iconSize: 20,
                              padding: EdgeInsets.zero,
                              constraints:
                                  const BoxConstraints(
                                minWidth: 28,
                                minHeight: 28,
                              ),
                              onPressed: () {

                                if (isInCart) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        AppConstants
                                            .productInCartMessage,
                                      ),
                                      duration: AppConstants
                                          .snackBarDurationShort,
                                    ),
                                  );
                                } else {
                                  cartProvider
                                      .addToCart(product);

                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        AppConstants
                                            .addedToCartMessage,
                                      ),
                                      duration: AppConstants
                                          .snackBarDuration,
                                    ),
                                  );
                                }
                              },
                            );
                          },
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