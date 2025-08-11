import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/cart_item_list_controller.dart';
import 'package:svr/viewmodels/remove_cart_item_provider.dart';
import 'package:svr/viewmodels/update_quantity_controller.dart';
import 'package:svr/views/orders/place_order_screen.dart';

class CartScreen extends StatefulWidget {
  // const CartScreen({super.key});
  final bool fromAddedButton;

  const CartScreen({super.key, this.fromAddedButton = false});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // late RemoveCartItemController removeController;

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

    double totalPrice = cartProvider.cartItems.fold(
      0.0,
      (sum, item) =>
          sum + (double.tryParse(item.product.salePrice) ?? 0) * item.quantity,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primary,
        iconTheme: const IconThemeData(color: Colors.white),
        elevation: 1,
        automaticallyImplyLeading: widget.fromAddedButton, // 👈 KEY LINE
      ),
      body: SafeArea(
        child:
            cartProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : cartProvider.cartItems.isEmpty
                ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 100,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Nothing in Your Cart?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 32.0),
                        child: Text(
                          "That's okay, take your time and browse through our products until you find what you're looking for.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                )
                : Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 120),
                      child: ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: cartProvider.cartItems.length,
                        itemBuilder: (context, index) {
                          final item = cartProvider.cartItems[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            margin: const EdgeInsets.only(bottom: 12),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      (item.product.productImages != null &&
                                              item
                                                  .product
                                                  .productImages!
                                                  .isNotEmpty)
                                          ? '${ApiConstants.imageurl}/${item.product.productImages![0].image}'
                                          : 'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                                      width: 70,
                                      height: 70,
                                      fit: BoxFit.cover,
                                    ),

                                    // Image.network(
                                    //   item.product.productImages.isNotEmpty
                                    //       ? '${ApiConstants.imageurl}/${item.product.productImages[0].image}'
                                    //       : 'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                                    //   width: 70,
                                    //   height: 70,
                                    //   fit: BoxFit.cover,
                                    // ),
                                  ),

                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              item.product.name,
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            IconButton(
                                              icon: Icon(
                                                Icons.delete,
                                                color: Colors.red,
                                              ),
                                              onPressed: () async {
                                                final productId =
                                                    item.productId;
                                                final success =
                                                    await removeController
                                                        .removeItem(productId);
                                                if (success) {
                                                  await cartProvider
                                                      .fetchCartItems(); // ✅ await karo
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                        "Item removed",
                                                      ),
                                                    ),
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
                                              },
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          '₹${item.product.salePrice}',
                                          style: const TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          children: [
                                            IconButton(
                                              onPressed: () async {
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
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          updateController
                                                              .responseMessage,
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                              icon: const Icon(
                                                Icons.remove_circle_outline,
                                              ),
                                            ),
                                            Text(
                                              item.quantity.toString(),
                                              style: const TextStyle(
                                                fontSize: 16,
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () async {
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
                                                  } else {
                                                    ScaffoldMessenger.of(
                                                      context,
                                                    ).showSnackBar(
                                                      SnackBar(
                                                        content: Text(
                                                          updateController
                                                              .responseMessage,
                                                        ),
                                                      ),
                                                    );
                                                  }
                                                }
                                              },
                                              icon: const Icon(
                                                Icons.add_circle_outline,
                                              ),
                                            ),
                                          ],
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
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, -1),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Total",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "₹${totalPrice.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder:
                                          (_) => BillingScreen(
                                            cartItems: cartProvider.cartItems,
                                          ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 14,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "Proceed to Checkout",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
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
