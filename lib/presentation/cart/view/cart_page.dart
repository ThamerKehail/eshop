import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/presentation/common/cubit/cart_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class CartPageWrapper extends StatelessWidget {
  const CartPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CartCubit>()..getCart(),
      child: const CartPage(),
    );
  }
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new, color: ColorManager.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'shopping_cart'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: ColorManager.black,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocListener<CartCubit, CartState>(
        listener: (context, state) {
          if (state is CartUpdatedSuccess) {
            // Refresh cart after update
            context.read<CartCubit>().getCart();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('cart_updated_successfully'.tr()),
                  backgroundColor: Colors.green,
                ),
              );
            }
          } else if (state is CartRemovedSuccess) {
            // Refresh cart after removal
            context.read<CartCubit>().getCart();
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('item_removed_from_cart'.tr()),
                  backgroundColor: Colors.orange,
                ),
              );
            }
          }
        },
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            if (state is CartLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CartLoadedSuccess) {
              final cart = state.cart;
              if (cart.items.isEmpty) {
                return _buildEmptyCart();
              }
              return _buildCartContent(cart);
            } else if (state is CartError) {
              return _buildError(state.message);
            }
            return _buildEmptyCart();
          },
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: ColorManager.grey,
          ),
          const SizedBox(height: AppSize.s16),
          Text(
            'empty_cart'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s8),
          Text(
            'add_some_items_to_get_started'.tr(),
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
          ),
          const SizedBox(height: AppSize.s32),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p32,
                vertical: AppPadding.p16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
              ),
            ),
            child: Text(
              'continue_shopping'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 80, color: Colors.red),
          const SizedBox(height: AppSize.s16),
          Text(
            'error_loading_cart'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s8),
          Text(
            message,
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSize.s32),
          ElevatedButton(
            onPressed: () => context.read<CartCubit>().getCart(),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p32,
                vertical: AppPadding.p16,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSize.s12),
              ),
            ),
            child: Text(
              'retry'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartContent(cart) {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(AppPadding.p16),
            itemCount: cart.items.length,
            itemBuilder: (context, index) {
              final item = cart.items[index];
              return _buildCartItem(item);
            },
          ),
        ),
        _buildCartSummary(cart),
      ],
    );
  }

  Widget _buildCartItem(item) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSize.s16),
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppSize.s12),
        boxShadow: [
          BoxShadow(
            color: ColorManager.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Product Image
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSize.s8),
              image: DecorationImage(
                image: NetworkImage(item.productImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: AppSize.s16),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item.productTitle,
                        style: getBoldStyle(
                          fontSize: FontSize.s16,
                          color: ColorManager.black,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Remove Button
                    IconButton(
                      onPressed: () => _showRemoveDialog(item),
                      icon: Icon(
                        Icons.delete_outline,
                        color: Colors.red,
                        size: 20,
                      ),
                      constraints: const BoxConstraints(),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
                const SizedBox(height: AppSize.s4),
                Text(
                  '${'unit_price'.tr()}: \$${item.price.toStringAsFixed(2)}',
                  style: getRegularStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.grey,
                  ),
                ),
                const SizedBox(height: AppSize.s8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Quantity Controls
                    Row(
                      children: [
                        // Decrease Button
                        GestureDetector(
                          onTap: () => _updateQuantity(
                            item.productId,
                            item.quantity - 1,
                          ),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: ColorManager.lightGrey.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(AppSize.s6),
                            ),
                            child: Icon(
                              Icons.remove,
                              size: 18,
                              color: ColorManager.black,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSize.s8),
                        // Quantity Display
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppPadding.p12,
                            vertical: AppPadding.p4,
                          ),
                          decoration: BoxDecoration(
                            color: ColorManager.lightGrey.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(AppSize.s6),
                          ),
                          child: Text(
                            '${item.quantity}',
                            style: getMediumStyle(
                              fontSize: FontSize.s14,
                              color: ColorManager.black,
                            ),
                          ),
                        ),
                        const SizedBox(width: AppSize.s8),
                        // Increase Button
                        GestureDetector(
                          onTap: () => _updateQuantity(
                            item.productId,
                            item.quantity + 1,
                          ),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: ColorManager.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(AppSize.s6),
                            ),
                            child: Icon(
                              Icons.add,
                              size: 18,
                              color: ColorManager.primary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Total Price
                    Text(
                      '\$${item.totalPrice.toStringAsFixed(2)}',
                      style: getBoldStyle(
                        fontSize: FontSize.s16,
                        color: ColorManager.primary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartSummary(cart) {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p20),
      decoration: BoxDecoration(
        color: ColorManager.white,
        boxShadow: [
          BoxShadow(
            color: ColorManager.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            // Cart Summary
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${'total_items'.tr()}:',
                  style: getMediumStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.black,
                  ),
                ),
                Text(
                  '${cart.totalItems}',
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSize.s8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${'total_amount'.tr()}:',
                  style: getBoldStyle(
                    fontSize: FontSize.s18,
                    color: ColorManager.black,
                  ),
                ),
                Text(
                  '\$${cart.totalAmount.toStringAsFixed(2)}',
                  style: getBoldStyle(
                    fontSize: FontSize.s20,
                    color: ColorManager.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSize.s20),

            // Checkout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    '/checkout',
                    arguments: {
                      'totalAmount': cart.totalAmount,
                      'totalItems': cart.totalItems,
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  padding: const EdgeInsets.symmetric(vertical: AppPadding.p16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.s12),
                  ),
                ),
                child: Text(
                  'proceed_to_checkout'.tr(),
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _updateQuantity(String productId, int newQuantity) {
    context.read<CartCubit>().updateCartWithAutoRemove(
      productId: productId,
      quantity: newQuantity,
    );
  }

  void _showRemoveDialog(item) {
    final cartCubit = context
        .read<CartCubit>(); // Capture the cubit before showing dialog
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            'remove_item'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          content: Text(
            '${'are_you_sure_remove_item'.tr()} "${item.productTitle}" ${'from_your_cart'.tr()}?',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'cancel'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.grey,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                cartCubit.removeFromCart(
                  item.productId,
                ); // Use the captured cubit
              },
              child: Text(
                'remove'.tr(),
                style: getMediumStyle(
                  fontSize: FontSize.s14,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
