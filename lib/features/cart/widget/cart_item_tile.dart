import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_practical/core/utils/app_color.dart';
import 'package:flutter/material.dart';

import '../../../models/cart_model.dart';

class CartItemTile extends StatelessWidget {
  final CartModel cartItem;
  final Function(int) onQuantityChanged;
  final VoidCallback onRemove;

  const CartItemTile({super.key, required this.cartItem, required this.onQuantityChanged, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final product = cartItem.product;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: product.image,
              height: 90,
              width: 80,
              fit: BoxFit.contain,
              placeholder: (context, url) => const SizedBox(
                height: 90,
                width: 80,
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              errorWidget: (context, url, error) =>
                  const SizedBox(height: 90, width: 80, child: Icon(Icons.image_not_supported_outlined)),
            ),
          ),

          const SizedBox(width: 12),

          // Product details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                ),

                const SizedBox(height: 6),

                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.primary),
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    // Decrease quantity
                    _quantityButton(
                      icon: Icons.remove,
                      onTap: () {
                        onQuantityChanged(cartItem.quantity - 1);
                      },
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        '${cartItem.quantity}',
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                    ),

                    // Increase quantity
                    _quantityButton(
                      icon: Icons.add,
                      onTap: () {
                        onQuantityChanged(cartItem.quantity + 1);
                      },
                    ),

                    const Spacer(),

                    // Remove product
                    IconButton(
                      onPressed: onRemove,
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      tooltip: 'Remove item',
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                Text(
                  'Subtotal: \$${cartItem.totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quantityButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        height: 28,
        width: 28,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16),
      ),
    );
  }
}
