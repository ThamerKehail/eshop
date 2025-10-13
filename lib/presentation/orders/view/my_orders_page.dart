import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/app/di.dart';
import 'package:eshop/presentation/orders/cubit/my_orders_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:eshop/domain/models/my_orders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({super.key});

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class MyOrdersPageWrapper extends StatelessWidget {
  const MyOrdersPageWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MyOrdersCubit>()..getMyOrders(),
      child: const MyOrdersPage(),
    );
  }
}

class _MyOrdersPageState extends State<MyOrdersPage> {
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
          'my_orders'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s20,
            color: ColorManager.black,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<MyOrdersCubit, MyOrdersState>(
        builder: (context, state) {
          if (state is MyOrdersLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MyOrdersLoaded) {
            final orders = state.orders.orders;
            if (orders.isEmpty) {
              return _buildEmptyOrders();
            }
            return _buildOrdersList(orders);
          } else if (state is MyOrdersError) {
            return _buildError(state.message);
          }
          return _buildEmptyOrders();
        },
      ),
    );
  }

  Widget _buildEmptyOrders() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 80, color: ColorManager.grey),
          const SizedBox(height: AppSize.s16),
          Text(
            'no_orders_yet'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s8),
          Text(
            'you_havent_placed_any_orders_yet'.tr(),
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
              'start_shopping'.tr(),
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
            'error_loading_orders'.tr(),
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
            onPressed: () => context.read<MyOrdersCubit>().getMyOrders(),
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

  Widget _buildOrdersList(List<OrderDomain> orders) {
    return RefreshIndicator(
      onRefresh: () => context.read<MyOrdersCubit>().getMyOrders(),
      child: ListView.builder(
        padding: const EdgeInsets.all(AppPadding.p16),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return _buildOrderCard(order);
        },
      ),
    );
  }

  Widget _buildOrderCard(OrderDomain order) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSize.s16),
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.white,
        borderRadius: BorderRadius.circular(AppSize.s12),
        border: Border.all(color: ColorManager.lightGrey),
        boxShadow: [
          BoxShadow(
            color: ColorManager.grey.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '${'order_number'.tr()}: ${order.orderNumber}',
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              const SizedBox(width: AppSize.s8),
              _buildStatusChip(order.orderStatus),
            ],
          ),
          const SizedBox(height: AppSize.s8),
          Text(
            '${'order_date'.tr()}: ${_formatDate(order.createdAt)}',
            style: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
          ),
          const SizedBox(height: AppSize.s12),

          // Order items
          ...order.items.map((item) => _buildOrderItem(item)).toList(),

          const SizedBox(height: AppSize.s12),
          const Divider(),
          const SizedBox(height: AppSize.s8),

          // Order summary
          _buildOrderSummary(order),

          const SizedBox(height: AppSize.s12),

          // Shipping info
          _buildShippingInfo(order.shippingAddress),
        ],
      ),
    );
  }

  Widget _buildOrderItem(OrderItemDomain item) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppPadding.p8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSize.s8),
            child: Image.network(
              item.productSnapshot.coverImage,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 60,
                  height: 60,
                  color: ColorManager.lightGrey,
                  child: Icon(
                    Icons.image_not_supported,
                    color: ColorManager.grey,
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: AppSize.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productSnapshot.title,
                  style: getBoldStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSize.s4),
                Text(
                  '${'quantity'.tr()}: ${item.quantity}',
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '\$${item.totalPrice.toStringAsFixed(2)}',
            style: getBoldStyle(
              fontSize: FontSize.s14,
              color: ColorManager.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color backgroundColor;
    Color textColor;
    String displayStatus;

    switch (status.toLowerCase()) {
      case 'pending':
        backgroundColor = Colors.orange;
        textColor = ColorManager.white;
        displayStatus = 'pending'.tr();
        break;
      case 'processing':
        backgroundColor = Colors.blue;
        textColor = ColorManager.white;
        displayStatus = 'processing'.tr();
        break;
      case 'shipped':
        backgroundColor = Colors.purple;
        textColor = ColorManager.white;
        displayStatus = 'shipped'.tr();
        break;
      case 'delivered':
        backgroundColor = Colors.green;
        textColor = ColorManager.white;
        displayStatus = 'delivered'.tr();
        break;
      case 'cancelled':
        backgroundColor = Colors.red;
        textColor = ColorManager.white;
        displayStatus = 'cancelled'.tr();
        break;
      default:
        backgroundColor = ColorManager.grey;
        textColor = ColorManager.white;
        displayStatus = status.tr();
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p8,
        vertical: AppPadding.p4,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppSize.s16),
      ),
      child: Text(
        displayStatus,
        style: getBoldStyle(fontSize: FontSize.s12, color: textColor),
      ),
    );
  }

  Widget _buildOrderSummary(OrderDomain order) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'order_summary'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s16,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'subtotal'.tr(),
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
            ),
            Text(
              '\$${order.subtotal.toStringAsFixed(2)}',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSize.s4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'shipping'.tr(),
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
            ),
            Text(
              '\$${order.shippingCost.toStringAsFixed(2)}',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSize.s4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'tax'.tr(),
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.grey,
              ),
            ),
            Text(
              '\$${order.tax.toStringAsFixed(2)}',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.black,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSize.s8),
        const Divider(),
        const SizedBox(height: AppSize.s8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'total'.tr(),
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.black,
              ),
            ),
            Text(
              '\$${order.total.toStringAsFixed(2)}',
              style: getBoldStyle(
                fontSize: FontSize.s16,
                color: ColorManager.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildShippingInfo(OrderShippingAddressDomain address) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'shipping_address'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s16,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s8),
        Text(
          '${address.fullName}\n${address.street}\n${address.city}, ${address.state} ${address.zipCode}\n${address.country}\n${address.phone}',
          style: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.grey,
          ),
        ),
      ],
    );
  }

  String _formatDate(String dateString) {
    final date = DateTime.parse(dateString);
    final formatter = DateFormat('MMM dd, yyyy');
    return formatter.format(date);
  }
}
