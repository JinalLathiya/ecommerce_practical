import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_practical/core/api/dio_clients.dart';
import 'package:ecommerce_practical/core/utils/app_color.dart';
import 'package:ecommerce_practical/core/widgets/comman_appbar.dart';
import 'package:ecommerce_practical/core/widgets/comman_button.dart';
import 'package:ecommerce_practical/core/widgets/comman_loader.dart';
import 'package:ecommerce_practical/features/cart/cubit/cart_cubit.dart';
import 'package:ecommerce_practical/services/product_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/product_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late final ProductService _productService;

  ProductModel? product;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _productService = ProductService(DioClient());
    _fetchProductDetails();
  }

  Future<void> _fetchProductDetails() async {
    try {
      final result = await _productService.getProductDetails(widget.productId);

      if (!mounted) return;

      setState(() {
        product = result;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = 'Unable to load product details.';
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: 'Product Details'),
      body: isLoading
          ? const CommonLoader()
          : errorMessage != null
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(errorMessage!),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        isLoading = true;
                        errorMessage = null;
                      });
                      _fetchProductDetails();
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            )
          : _buildProductDetails(),
    );
  }

  Widget _buildProductDetails() {
    final item = product!;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: SizedBox(
                    height: 260,
                    child: CachedNetworkImage(
                      imageUrl: item.image,
                      fit: BoxFit.contain,
                      placeholder: (context, url) => const CommonLoader(),
                      errorWidget: (context, url, error) => const Icon(Icons.image_not_supported_outlined, size: 60),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  item.category.toUpperCase(),
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.w600),
                ),

                const SizedBox(height: 10),

                Text(item.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

                const SizedBox(height: 12),

                Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.warning, size: 20),
                    const SizedBox(width: 5),
                    Text(
                      '${item.rating} (${item.ratingCount} reviews)',
                      style: const TextStyle(color: AppColors.textSecondary),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Text(
                  '\$${item.price.toStringAsFixed(2)}',
                  style: const TextStyle(color: AppColors.primary, fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                const Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

                const SizedBox(height: 8),

                Text(
                  item.description,
                  style: const TextStyle(fontSize: 15, height: 1.6, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(16),
          child: CommonButton(
            title: 'Add to Cart',
            onPressed: () {
              context.read<CartCubit>().addToCart(product!);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Product added to cart successfully!'), duration: Duration(seconds: 2)),
              );
            },
          ),
        ),
      ],
    );
  }
}
