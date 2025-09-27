import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/cart_item_list_controller.dart';
import 'package:svr/viewmodels/remove_cart_item_provider.dart';
import 'package:svr/viewmodels/update_quantity_controller.dart';
import 'package:svr/views/orders/billing_screen.dart';

class CartScreen extends StatefulWidget {
  final bool fromAddedButton;

  const CartScreen({super.key, this.fromAddedButton = false});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  Set<String> removingItems = {}; // keeps track of items being removed

  @override
  void initState() {
    super.initState();
    Provider.of<CartItemController>(context, listen: false).fetchCartItems();
  }

  @override
  Widget build(BuildContext context) {
    final removeController = Provider.of<RemoveCartItemController>(context);
    final cartProvider = Provider.of<CartItemController>(context);
    final updateController = Provider.of<UpdateCartQuantityController>(context);
    double totalPrice = cartProvider.cartItems.fold(0.0, (sum, item) {
      final price = double.tryParse(item.product.salePrice) ?? 0;
      final discountPercent = double.tryParse(item.product.discount) ?? 0;
      final offerPrice = price * (1 - discountPercent / 100);
      return sum + (offerPrice * item.quantity);
    });
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 0,
        automaticallyImplyLeading: widget.fromAddedButton,
      ),
      body: SafeArea(
        child:
            cartProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : cartProvider.cartItems.isEmpty
                ? _buildEmptyCart()
                : Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 130),
                      child: ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: cartProvider.cartItems.length,
                        itemBuilder: (context, index) {
                          final item = cartProvider.cartItems[index];
                          final price =
                              double.tryParse(item.product.salePrice) ?? 0;
                          final discountPercent =
                              double.tryParse(item.product.discount) ?? 0;
                          final gstPercent =
                              double.tryParse(item.product.gst) ?? 0;
                          final offerPrice =
                              price * (1 - discountPercent / 100);

                          return Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: AppColors.primary.withOpacity(0.05),
                              border: Border.all(
                                color: AppColors.primary.withOpacity(0.3),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(15),
                                    child: Image.network(
                                      (item.product.productImages != null &&
                                              item
                                                  .product
                                                  .productImages
                                                  .isNotEmpty)
                                          ? '${ApiConstants.imageurl}/${item.product.productImages[0].image}'
                                          : 'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                                      width: 85,
                                      height: 85,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                item.product.name,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                            IconButton(
                                              icon:
                                                   removingItems.contains(
                                                        item.productId,
                                                      )
                                                      ? const SizedBox(
                                                        width: 18,
                                                        height: 18,
                                                        child:
                                                            CircularProgressIndicator(
                                                              strokeWidth: 2,
                                                            ),
                                                      )
                                                      : const Icon(
                                                        Icons.delete_outline,
                                                        color: Colors.redAccent,
                                                        size: 20,
                                                      ),
                                              onPressed:
                                                  removingItems.contains(
                                                        item.productId,
                                                      )
                                                      ? null
                                                      : () async {
                                                        setState(() {
                                                          removingItems.add(
                                                            item.productId,
                                                          );
                                                        });

                                                        final success =
                                                            await removeController
                                                                .removeItem(
                                                                  item.productId,
                                                                );

                                                        if (success) {
                                                          setState(() {
                                                            cartProvider
                                                                .cartItems
                                                                .removeAt(
                                                                  index,
                                                                );
                                                          });
                                                          Fluttertoast.showToast(
                                                            msg: "Item removed",
                                                            toastLength:
                                                                Toast
                                                                    .LENGTH_SHORT,
                                                            gravity:
                                                                ToastGravity
                                                                    .BOTTOM,
                                                          );
                                                        } else {
                                                          ScaffoldMessenger.of(
                                                            context,
                                                          ).showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                removeController
                                                                    .responseMessage,
                                                              ),
                                                            ),
                                                          );
                                                        }

                                                        setState(() {
                                                          removingItems.remove(
                                                            item.productId,
                                                          );
                                                        });
                                                      },
                                            ),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              "↓ ${discountPercent.toStringAsFixed(0)}%",
                                              style: const TextStyle(
                                                color: Colors.green,
                                                fontSize: 13,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              "₹${price.toStringAsFixed(0)}",
                                              style: const TextStyle(
                                                decoration:
                                                    TextDecoration.lineThrough,
                                                color: Colors.grey,
                                                fontSize: 13,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              '₹${offerPrice.toStringAsFixed(0)}',
                                              style: const TextStyle(
                                                color: Colors.green,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 15,
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 6),

                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8.0,
                                          ),
                                          child: Row(
                                            children: [
                                              _qtyButton(
                                                icon: Icons.remove,
                                                onTap: () async {
                                                  if (item.quantity > 1 &&
                                                      !updateController
                                                          .isLoading) {
                                                    final newQty =
                                                        item.quantity - 1;
                                                    final success =
                                                        await updateController
                                                            .updateQuantity(
                                                              item.productId,
                                                              newQty,
                                                            );
                                                    if (success) {
                                                      setState(
                                                        () =>
                                                            item.quantity =
                                                                newQty,
                                                      );
                                                    }
                                                  }
                                                },
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                    ),
                                                child: Text(
                                                  item.quantity.toString(),
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                              _qtyButton(
                                                icon: Icons.add,
                                                onTap: () async {
                                                  if (!updateController
                                                      .isLoading) {
                                                    final newQty =
                                                        item.quantity + 1;
                                                    final success =
                                                        await updateController
                                                            .updateQuantity(
                                                              item.productId,
                                                              newQty,
                                                            );
                                                    if (success) {
                                                      setState(
                                                        () =>
                                                            item.quantity =
                                                                newQty,
                                                      );
                                                    }
                                                  }
                                                },
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    _buildBottomBar(totalPrice, cartProvider, context),
                  ],
                ),
      ),
    );
  }

  Widget _qtyButton({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(100),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppColors.primary.withOpacity(0.05),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        padding: const EdgeInsets.all(2),
        child: Icon(icon, size: 15),
      ),
    );
  }

  Widget _buildBottomBar(
    double totalPrice,
    CartItemController cartProvider,
    BuildContext context,
  ) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.95),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  "₹${totalPrice.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (_) =>
                              BillingScreen(cartItems: cartProvider.cartItems),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  "Proceed to Checkout",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.remove_shopping_cart,
              size: 120,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 20),
            const Text(
              "Your Cart is Empty!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              "Looks like you haven't added anything to your cart yet.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}
