import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/models/response/cart_item_list_response.dart';
import 'package:svr/viewmodels/remove_cart_item_provider.dart';
import 'package:svr/viewmodels/update_quantity_controller.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';
import 'package:svr/views/services/service_detail.dart';

import '../../widgets/billing screen components/address_card.dart';
import '../../widgets/billing screen components/cart_item_card.dart';
import '../../widgets/billing screen components/payment_section.dart';
import '../../widgets/billing screen components/price_details_card.dart';
import '../../widgets/billing screen components/service_item_card.dart';

class BillingScreen extends StatefulWidget {
  final List<CartItem>? cartItems;
  final BillingServiceItem? serviceItem;

  const BillingScreen({super.key, this.cartItems, this.serviceItem});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  late List<CartItem> _cartItems;
  String? selectedAddress;
  String selectedPaymentMode = 'cod';

  @override
  void initState() {
    super.initState();

    _cartItems = widget.cartItems ?? [];

    final profileProvider = Provider.of<ProfileProvider>(
      context,
      listen: false,
    );

    final buildingName = profileProvider.profile?.buildingName ?? '';
    final landmark = profileProvider.profile?.landmark ?? '';
    final city = profileProvider.profile?.city ?? '';
    final pincode = profileProvider.profile?.pincode ?? '';
    final address = profileProvider.profile?.address ?? '';


    selectedAddress = [
      if (buildingName.isNotEmpty) buildingName,
      if (landmark.isNotEmpty) ' $landmark',
      if (address.isNotEmpty) address,
      if (city.isNotEmpty) ' $city',
      if (pincode.isNotEmpty) ' $pincode',
    ].join(', ');

    // Optional: Update when profile changes
    profileProvider.addListener(() {
      if (mounted) {
        final updatedProfile = profileProvider.profile;
        setState(() {
          selectedAddress = [
            if (updatedProfile?.buildingName?.isNotEmpty ?? false)
              updatedProfile!.buildingName!,
            if (updatedProfile?.landmark?.isNotEmpty ?? false)
              ' ${updatedProfile!.landmark!}',
            if (updatedProfile?.address?.isNotEmpty ?? false)
              updatedProfile!.address!,
            if (updatedProfile?.city?.isNotEmpty ?? false)
              ' ${updatedProfile!.city!}',
            if (updatedProfile?.pincode?.isNotEmpty ?? false)
              ' ${updatedProfile!.pincode!}',
          ].join(', ');
        });
      }
    });
  }

  bool get isServiceBooking => widget.serviceItem != null;

  double get originalTotal => _cartItems.fold(
    0.0,
    (sum, item) =>
        sum + ((double.tryParse(item.product.salePrice) ?? 0) * item.quantity),
  );

  double get totalDiscount => _cartItems.fold(0.0, (sum, item) {
    final price = double.tryParse(item.product.salePrice) ?? 0;
    final discountPercent = double.tryParse(item.product.discount) ?? 0;
    return sum + ((price * discountPercent / 100) * item.quantity);
  });

  double get totalGST => _cartItems.fold(0.0, (sum, item) {
    final price = double.tryParse(item.product.salePrice) ?? 0;
    final discountPercent = double.tryParse(item.product.discount) ?? 0;
    final gstPercent = double.tryParse(item.product.gst) ?? 0;
    final priceAfterDiscount = price * (1 - discountPercent / 100);
    final gstAmount = (priceAfterDiscount * gstPercent / 100) * item.quantity;
    return sum + gstAmount;
  });

  double get totalAmount {
    if (isServiceBooking) {
      return double.tryParse(widget.serviceItem!.service.rate) ?? 0.0;
    } else {
      return originalTotal - totalDiscount + totalGST;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          isServiceBooking ? "Book Service" : "CheckOut",
          style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  AddressCard(address: selectedAddress),
                  const SizedBox(height: 10),
                  if (isServiceBooking)
                    ServiceItemCard(serviceItem: widget.serviceItem!)
                  else
                    ..._cartItems
                        .map(
                          (item) => CartItemCard(
                            item: item,
                            onRemove: () async {
                              final removeController =
                                  Provider.of<RemoveCartItemController>(
                                    context,
                                    listen: false,
                                  );
                              final success = await removeController.removeItem(
                                item.productId,
                              );
                              if (success)
                                setState(() => _cartItems.remove(item));
                            },
                            onQuantityChange: (newQty) async {
                              final updateController =
                                  Provider.of<UpdateCartQuantityController>(
                                    context,
                                    listen: false,
                                  );
                              final success = await updateController
                                  .updateQuantity(item.productId, newQty);
                              if (success)
                                setState(() => item.quantity = newQty);
                            },
                          ),
                        )
                        .toList(),
                  PriceDetailsCard(
                    originalTotal: originalTotal,
                    totalDiscount: totalDiscount,
                    totalGST: totalGST,
                    totalAmount: totalAmount,
                    isServiceBooking: isServiceBooking,
                  ),
                ],
              ),
            ),

            PaymentSection(
              totalAmount: totalAmount,
              originalTotal: originalTotal,
              cartItems: _cartItems,
              selectedAddress: selectedAddress,
              isServiceBooking: isServiceBooking,
              serviceItem: widget.serviceItem,
            ),
          ],
        ),
      ),
    );
  }
}
