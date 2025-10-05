import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/strings_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Mock cart items data
  List<CartItem> cartItems = [
    CartItem(
      id: '1',
      name: 'iPhone 15 Pro',
      price: 999.99,
      quantity: 1,
      image: 'assets/images/iphone.jpg',
      color: 'Natural Titanium',
      size: '128GB',
    ),
    CartItem(
      id: '2',
      name: 'AirPods Pro',
      price: 249.99,
      quantity: 2,
      image: 'assets/images/airpods.jpg',
      color: 'White',
      size: 'One Size',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: SafeArea(
        child: cartItems.isEmpty ? _buildEmptyCart() : _buildCartWithItems(),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppPadding.p24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppPadding.p32),
              decoration: BoxDecoration(
                color: ColorManager.extraLightGrey,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_cart_outlined,
                size: AppSize.s64,
                color: ColorManager.textLightGrey,
              ),
            ),
            const SizedBox(height: AppSize.s24),
            Text(
              StringsManager.emptyCart,
              style: getBoldStyle(
                fontSize: FontSize.s24,
                color: ColorManager.black,
              ),
            ),
            const SizedBox(height: AppSize.s12),
            Text(
              'Add items to your cart to get started',
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.darkGrey,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSize.s32),
            SizedBox(
              width: double.infinity,
              height: AppSize.s56,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to home or products page
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.primary,
                  foregroundColor: ColorManager.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSize.s16),
                  ),
                ),
                child: Text(
                  StringsManager.startShopping,
                  style: getSemiBoldStyle(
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

  Widget _buildCartWithItems() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p24),
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              return _buildCartItem(cartItems[index], index);
            },
          ),
        ),
        _buildCheckoutSection(),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(AppPadding.p24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            StringsManager.myCart,
            style: getBoldStyle(
              fontSize: FontSize.s28,
              color: ColorManager.black,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppPadding.p12,
              vertical: AppPadding.p8,
            ),
            decoration: BoxDecoration(
              color: ColorManager.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSize.s20),
            ),
            child: Text(
              '${cartItems.length} items',
              style: getSemiBoldStyle(
                fontSize: FontSize.s14,
                color: ColorManager.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(CartItem item, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSize.s16),
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppSize.s16),
        boxShadow: [
          BoxShadow(
            color: ColorManager.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Product Image
          Container(
            width: AppSize.s70,
            height: AppSize.s70,
            decoration: BoxDecoration(
              color: ColorManager.extraLightGrey,
              borderRadius: BorderRadius.circular(AppSize.s12),
            ),
            child: Icon(
              Icons.image,
              color: ColorManager.textLightGrey,
              size: AppSize.s32,
            ),
          ),
          const SizedBox(width: AppSize.s16),
          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: getSemiBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSize.s4),
                Text(
                  '${item.color} • ${item.size}',
                  style: getRegularStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.darkGrey,
                  ),
                ),
                const SizedBox(height: AppSize.s8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${item.price.toStringAsFixed(2)}',
                      style: getBoldStyle(
                        fontSize: FontSize.s18,
                        color: ColorManager.primary,
                      ),
                    ),
                    _buildQuantitySelector(item),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector(CartItem item) {
    return Container(
      decoration: BoxDecoration(
        color: ColorManager.extraLightGrey,
        borderRadius: BorderRadius.circular(AppSize.s8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildQuantityButton(
            icon: Icons.remove,
            onPressed: () => _updateQuantity(item, item.quantity - 1),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppPadding.p16),
            child: Text(
              item.quantity.toString(),
              style: getSemiBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.black,
              ),
            ),
          ),
          _buildQuantityButton(
            icon: Icons.add,
            onPressed: () => _updateQuantity(item, item.quantity + 1),
          ),
        ],
      ),
    );
  }

  Widget _buildQuantityButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(AppPadding.p8),
        child: Icon(icon, size: AppSize.s16, color: ColorManager.darkGrey),
      ),
    );
  }

  Widget _buildCheckoutSection() {
    double subtotal = cartItems.fold(
      0,
      (sum, item) => sum + (item.price * item.quantity),
    );

    return Container(
      padding: const EdgeInsets.all(AppPadding.p24),
      decoration: BoxDecoration(
        color: ColorManager.white,
        boxShadow: [
          BoxShadow(
            color: ColorManager.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                StringsManager.subtotal,
                style: getRegularStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.darkGrey,
                ),
              ),
              Text(
                '\$${subtotal.toStringAsFixed(2)}',
                style: getSemiBoldStyle(
                  fontSize: FontSize.s18,
                  color: ColorManager.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSize.s16),
          SizedBox(
            width: double.infinity,
            height: AppSize.s56,
            child: ElevatedButton(
              onPressed: () {
                _handleCheckout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                foregroundColor: ColorManager.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSize.s16),
                ),
              ),
              child: Text(
                '${StringsManager.checkout} • \$${subtotal.toStringAsFixed(2)}',
                style: getSemiBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _updateQuantity(CartItem item, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        cartItems.removeWhere((cartItem) => cartItem.id == item.id);
      } else {
        final index = cartItems.indexWhere(
          (cartItem) => cartItem.id == item.id,
        );
        if (index != -1) {
          cartItems[index] = item.copyWith(quantity: newQuantity);
        }
      }
    });
  }

  void _handleCheckout() {
    // Navigate to checkout page
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Checkout functionality coming soon!'),
        backgroundColor: ColorManager.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s12),
        ),
      ),
    );
  }
}

// Cart Item Model
class CartItem {
  final String id;
  final String name;
  final double price;
  final int quantity;
  final String image;
  final String color;
  final String size;

  CartItem({
    required this.id,
    required this.name,
    required this.price,
    required this.quantity,
    required this.image,
    required this.color,
    required this.size,
  });

  CartItem copyWith({
    String? id,
    String? name,
    double? price,
    int? quantity,
    String? image,
    String? color,
    String? size,
  }) {
    return CartItem(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      image: image ?? this.image,
      color: color ?? this.color,
      size: size ?? this.size,
    );
  }
}
