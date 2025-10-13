import 'package:easy_localization/easy_localization.dart';
import 'package:eshop/data/requests/order_request.dart';
import 'package:eshop/presentation/checkout/cubit/checkout_cubit.dart';
import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CheckoutPage extends StatefulWidget {
  final double totalAmount;
  final int totalItems;

  const CheckoutPage({
    super.key,
    required this.totalAmount,
    required this.totalItems,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipCodeController = TextEditingController();
  final _countryController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedPaymentMethod = 'credit_card';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Pre-fill with default data as requested
    _fullNameController.text = 'Emma Thompson';
    _streetController.text = '10 Downing Street';
    _cityController.text = 'London';
    _stateController.text = 'England';
    _zipCodeController.text = 'SW1A 2AA';
    _countryController.text = 'United Kingdom';
    _phoneController.text = '+44-20-7930-4832';
    _notesController.text =
        'International delivery - please include customs declaration';
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    _countryController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutCubit, CheckoutState>(
      listener: (context, state) {
        if (!mounted) return; // Check if widget is still mounted

        if (state is CheckoutLoading) {
          if (mounted) {
            setState(() {
              _isLoading = true;
            });
          }
        } else if (state is CheckoutSuccess) {
          if (mounted) {
            setState(() {
              _isLoading = false;
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${'order_placed_successfully'.tr()}! ${'order_hash'.tr()}${state.order.orderNumber}',
                ),
                backgroundColor: Colors.green,
              ),
            );

            // Navigate back to cart or home
            Navigator.of(context).pop();
            Navigator.of(context).pop(); // Go back to cart page as well
          }
        } else if (state is CheckoutError) {
          if (mounted) {
            setState(() {
              _isLoading = false;
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${'error_placing_order'.tr()}: ${state.message}',
                ),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      },
      child: Scaffold(
        backgroundColor: ColorManager.white,
        appBar: AppBar(
          backgroundColor: ColorManager.white,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_ios_new, color: ColorManager.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'checkout'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s20,
              color: ColorManager.black,
            ),
          ),
          centerTitle: true,
        ),
        body: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppPadding.p16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOrderSummary(),
                const SizedBox(height: AppSize.s24),
                _buildShippingAddressSection(),
                const SizedBox(height: AppSize.s24),
                _buildPaymentMethodSection(),
                const SizedBox(height: AppSize.s24),
                _buildNotesSection(),
                const SizedBox(height: AppSize.s32),
                _buildPlaceOrderButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(AppPadding.p16),
      decoration: BoxDecoration(
        color: ColorManager.lightGrey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSize.s12),
        border: Border.all(color: ColorManager.lightGrey.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'order_summary'.tr(),
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: ColorManager.black,
            ),
          ),
          const SizedBox(height: AppSize.s12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${'total_items'.tr()}:',
                style: getRegularStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.black,
                ),
              ),
              Text(
                '${widget.totalItems}',
                style: getMediumStyle(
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
                  fontSize: FontSize.s16,
                  color: ColorManager.black,
                ),
              ),
              Text(
                '\$${widget.totalAmount.toStringAsFixed(2)}',
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildShippingAddressSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'shipping_address'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s16),
        _buildTextField(
          controller: _fullNameController,
          label: 'full_name'.tr(),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'please_enter_full_name'.tr();
            }
            return null;
          },
        ),
        const SizedBox(height: AppSize.s16),
        _buildTextField(
          controller: _streetController,
          label: 'street_address'.tr(),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'please_enter_street_address'.tr();
            }
            return null;
          },
        ),
        const SizedBox(height: AppSize.s16),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: _cityController,
                label: 'city'.tr(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'please_enter_city'.tr();
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: AppSize.s16),
            Expanded(
              child: _buildTextField(
                controller: _stateController,
                label: 'state'.tr(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'please_enter_state'.tr();
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: _zipCodeController,
                label: 'zip_code'.tr(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'please_enter_zip_code'.tr();
                  }
                  return null;
                },
              ),
            ),
            const SizedBox(width: AppSize.s16),
            Expanded(
              child: _buildTextField(
                controller: _countryController,
                label: 'country'.tr(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'please_enter_country'.tr();
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSize.s16),
        _buildTextField(
          controller: _phoneController,
          label: 'phone_number'.tr(),
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'please_enter_phone_number'.tr();
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: getRegularStyle(
          fontSize: FontSize.s14,
          color: ColorManager.grey,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.s8),
          borderSide: BorderSide(color: ColorManager.lightGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.s8),
          borderSide: BorderSide(color: ColorManager.lightGrey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.s8),
          borderSide: BorderSide(color: ColorManager.primary),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.s8),
          borderSide: BorderSide(color: Colors.red),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppPadding.p12,
          vertical: AppPadding.p16,
        ),
      ),
    );
  }

  Widget _buildPaymentMethodSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'payment_method'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s16),
        _buildPaymentOption(
          'credit_card',
          'credit_card'.tr(),
          Icons.credit_card,
        ),
        _buildPaymentOption('debit_card', 'debit_card'.tr(), Icons.payment),
        _buildPaymentOption(
          'paypal',
          'paypal'.tr(),
          Icons.account_balance_wallet,
        ),
        _buildPaymentOption(
          'cash_on_delivery',
          'cash_on_delivery'.tr(),
          Icons.money,
        ),
      ],
    );
  }

  Widget _buildPaymentOption(String value, String title, IconData icon) {
    return RadioListTile<String>(
      value: value,
      groupValue: _selectedPaymentMethod,
      onChanged: (String? value) {
        setState(() {
          _selectedPaymentMethod = value!;
        });
      },
      title: Row(
        children: [
          Icon(icon, color: ColorManager.primary),
          const SizedBox(width: AppSize.s8),
          Text(
            title,
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: ColorManager.black,
            ),
          ),
        ],
      ),
      activeColor: ColorManager.primary,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildNotesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'order_notes_optional'.tr(),
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.black,
          ),
        ),
        const SizedBox(height: AppSize.s16),
        TextFormField(
          controller: _notesController,
          maxLines: 4,
          decoration: InputDecoration(
            hintText: 'any_special_instructions'.tr(),
            hintStyle: getRegularStyle(
              fontSize: FontSize.s14,
              color: ColorManager.grey,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSize.s8),
              borderSide: BorderSide(color: ColorManager.lightGrey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSize.s8),
              borderSide: BorderSide(color: ColorManager.lightGrey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSize.s8),
              borderSide: BorderSide(color: ColorManager.primary),
            ),
            contentPadding: const EdgeInsets.all(AppPadding.p12),
          ),
        ),
      ],
    );
  }

  Widget _buildPlaceOrderButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _placeOrder,
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.primary,
          padding: const EdgeInsets.symmetric(vertical: AppPadding.p16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.s12),
          ),
        ),
        child: _isLoading
            ? const CircularProgressIndicator(color: Colors.white)
            : Text(
                'place_order'.tr(),
                style: getBoldStyle(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                ),
              ),
      ),
    );
  }

  void _placeOrder() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // Create order request
      final orderRequest = OrderRequest(
        shippingAddress: ShippingAddress(
          fullName: _fullNameController.text,
          street: _streetController.text,
          city: _cityController.text,
          state: _stateController.text,
          zipCode: _zipCodeController.text,
          country: _countryController.text,
          phone: _phoneController.text,
        ),
        paymentMethod: _selectedPaymentMethod,
        notes: _notesController.text,
      );

      // Call the create order API
      context.read<CheckoutCubit>().createOrder(orderRequest);
    }
  }
}
