import 'package:ecommerce_practical/core/storage/preference_services.dart';
import 'package:ecommerce_practical/core/utils/app_color.dart';
import 'package:ecommerce_practical/core/widgets/comman_appbar.dart';
import 'package:ecommerce_practical/core/widgets/comman_button.dart';
import 'package:ecommerce_practical/core/widgets/comman_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/validators.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../../cart/cubit/cart_state.dart';
import '../cubit/checkout_cubit.dart';
import '../cubit/checkout_state.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();

    _nameController.text = PreferenceService.getString('shipping_name') ?? '';
    _addressController.text = PreferenceService.getString('shipping_address') ?? '';
    _phoneController.text = PreferenceService.getString('shipping_phone') ?? '';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _placeOrder(CartUpdated cartState) {
    if (!_formKey.currentState!.validate()) return;

    context.read<CheckoutCubit>().placeOrder(
      items: cartState.items,
      customerName: _nameController.text,
      address: _addressController.text,
      phone: _phoneController.text,
      totalAmount: cartState.totalAmount,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CommonAppBar(title: 'Checkout'),
      body: BlocConsumer<CheckoutCubit, CheckoutState>(
        listener: (context, state) async {
          if (state is CheckoutSuccess) {
            await context.read<CartCubit>().clearCart();

            if (!mounted) return;

            Navigator.pushReplacementNamed(context, '/order-success', arguments: state.orderId);
          }

          if (state is CheckoutError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, checkoutState) {
          return BlocBuilder<CartCubit, CartState>(
            builder: (context, cartState) {
              if (cartState is! CartUpdated || cartState.items.isEmpty) {
                return const Center(child: Text('Your cart is empty'));
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionTitle('Shipping Details'),
                      const SizedBox(height: 16),

                      CommonTextField(
                        controller: _nameController,
                        labelText: 'Full Name',
                        hintText: 'Enter your full name',
                        prefixIcon: Icons.person_outline,
                        validator: (value) => Validators.required(value, field: 'Name'),
                      ),

                      const SizedBox(height: 16),

                      CommonTextField(
                        controller: _phoneController,
                        labelText: 'Phone Number',
                        hintText: 'Enter 10-digit phone number',
                        prefixIcon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                        validator: Validators.phone,
                      ),

                      const SizedBox(height: 16),

                      CommonTextField(
                        controller: _addressController,
                        labelText: 'Delivery Address',
                        hintText: 'Enter your complete address',
                        prefixIcon: Icons.location_on_outlined,
                        maxLines: 3,
                        validator: (value) => Validators.required(value, field: 'Address'),
                      ),

                      const SizedBox(height: 28),

                      _sectionTitle('Order Summary'),
                      const SizedBox(height: 16),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [const Text('Total Items'), Text('${cartState.totalItems}')],
                            ),

                            const SizedBox(height: 12),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [const Text('Delivery'), const Text('Free')],
                            ),

                            const Divider(height: 24),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total Amount', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                Text(
                                  '\$${cartState.totalAmount.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      CommonButton(
                        title: 'Place Order',
                        isLoading: checkoutState is CheckoutLoading,
                        onPressed: checkoutState is CheckoutLoading ? null : () => _placeOrder(cartState),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    );
  }
}
