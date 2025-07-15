import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/models/response/cart_item_list_response.dart';
import 'package:svr/viewmodels/place_order_controller.dart';
import 'package:svr/viewmodels/cart_item_list.dart';
import 'package:svr/viewmodels/product_controller.dart';
import 'package:svr/views/dashboard/dashboard_screen.dart';
import 'package:svr/views/dashboard/home_screen.dart';

class BillingScreen extends StatefulWidget {
  final List<CartItem> cartItems;

  const BillingScreen({super.key, required this.cartItems});

  @override
  State<BillingScreen> createState() => _BillingScreenState();
}

class _BillingScreenState extends State<BillingScreen> {
  double get totalAmount {
    return widget.cartItems.fold(
      0.0,
      (sum, item) =>
          sum + (double.tryParse(item.product.salePrice) ?? 0) * item.quantity,
    );
  }

  Future<void> _placeOrder() async {
    final controller = Provider.of<OrderPlaceController>(
      context,
      listen: false,
    );
    final cartController = Provider.of<CartItemController>(
      context,
      listen: false,
    );
    final productController = Provider.of<ProductProvider>(
      context,
      listen: false,
    );
    final items =
        widget.cartItems
            .map(
              (item) => {
                "product_id": item.product.id,
                "quantity": item.quantity,
                "price": item.product.salePrice,
              },
            )
            .toList();

    final requestData = {"total_amount": totalAmount, "items": items};

    final success = await controller.placeOrder(requestData);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(controller.responseMessage)));

    if (success) {
      // ✅ Refresh Cart after order
      await productController.fetchProducts();

      // ✅ Navigate to Dashboard
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<OrderPlaceController>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Billing Details"),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Order Summary",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: widget.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = widget.cartItems[index];
                    final price =
                        (double.tryParse(item.product.salePrice) ?? 0) *
                        item.quantity;
                    return ListTile(
                      title: Text(item.product.name),
                      subtitle: Text(
                        "₹${item.product.salePrice} x ${item.quantity}",
                      ),
                      trailing: Text(
                        "₹${price.toStringAsFixed(2)}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    );
                  },
                ),
              ),
              const Divider(thickness: 1.2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Total Amount",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "₹${totalAmount.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.isLoading ? null : _placeOrder,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child:
                      controller.isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                            "Place Order",
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
