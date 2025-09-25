import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/models/response/product_response.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/viewmodels/add_to_cart_provider.dart';
import 'package:svr/viewmodels/cart_item_list_controller.dart';
import 'package:svr/viewmodels/product_controller.dart';
import 'package:svr/views/dashboard/product_details_screen.dart';
// yahan aapka productItem h./ona chahiye

class AllProductsScreen extends StatefulWidget {
  const AllProductsScreen({super.key});

  @override
  State<AllProductsScreen> createState() => _AllProductsScreenState();
}

class _AllProductsScreenState extends State<AllProductsScreen> {
  @override
  void initState() {
    super.initState();
    // Products fetch karna
    Provider.of<ProductProvider>(context, listen: false).fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("All Products"),
        backgroundColor: Colors.blue,
      ),
      body: SafeArea(
        child: Consumer<ProductProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.errorMessage.isNotEmpty) {
              return Center(child: Text(provider.errorMessage));
            }

            if (provider.productList.isEmpty) {
              return const Center(child: Text("No products available"));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 columns
                mainAxisSpacing: 12,
                crossAxisSpacing: 8,
                childAspectRatio: 0.6, // adjust according to your design
              ),
              itemCount: provider.productList.length,
              itemBuilder: (context, index) {
                final product = provider.productList[index];

                // aapka productItem widget
                return productItem(product, width, height);
              },
            );
          },
        ),
      ),
    );
  }

  /// Product Card
  Widget productItem(Product product, double width, double height) {
    final cartProvider = Provider.of<CartItemController>(context);
    final isInCart = cartProvider.cartItems.any(
      (item) => item.productId == product.id,
    );

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(productId: product.id),
          ),
        );
      },
      borderRadius: BorderRadius.circular(width * 0.04),
      child: Container(
        width: width * 0.5,
        margin: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.01,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(width * 0.04),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: width * 0.02,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(width * 0.04),
              ),
              child: Image.network(
                product.productImage.isNotEmpty
                    ? '${ApiConstants.imageurl}/${product.productImage.first}'
                    : 'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                height: height * 0.12,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            // ✅ बाकी content को Expanded में wrap करें
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(width * 0.025),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: width * 0.035,
                      ),
                    ),
                    SizedBox(height: height * 0.005),
                    Text(
                      product.description ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: width * 0.03,
                      ),
                    ),
                    SizedBox(height: height * 0.001),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "₹${product.salePrice}",
                          style: TextStyle(
                            color: Colors.orange,
                            fontWeight: FontWeight.bold,
                            fontSize: width * 0.035,
                          ),
                        ),
                        if (product.discount != "0.00" &&
                            product.discount != "0")
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.02,
                              vertical: height * 0.003,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(
                                width * 0.025,
                              ),
                            ),
                            child: Text(
                              "Save ${product.discount}%",
                              style: TextStyle(
                                color: Colors.green,
                                fontSize: width * 0.025,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 0),
                        child:
                            isInCart
                                ? OutlinedButton.icon(
                                  key: const ValueKey("cart"),
                                  onPressed:
                                      () => Navigator.pushNamed(
                                        context,
                                        AppRoutes.cartscreen,
                                      ),                                                                                                                                                    
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Colors.green),
                                  ),
                                  icon: Icon(
                                    Icons.check_circle,
                                    color: Colors.green,
                                    size: width * 0.05,
                                  ),
                                  label: Text(
                                    'Go to Cart',
                                    style: TextStyle(
                                      color: Colors.green,
                                      fontSize: width * 0.035,
                                    ),
                                  ),
                                )
                                : Consumer<AddToCartController>(
                                  builder: (context, addToCartController, _) {
                                    final isLoading = addToCartController
                                        .isProductLoading(
                                          product.id.toString(),
                                        );

                                    return ElevatedButton(
                                      key: ValueKey("add_${product.id}"),
                                      onPressed:
                                          isLoading
                                              ? null
                                              : () async {
                                                final success =
                                                    await addToCartController
                                                        .addToCart(
                                                          product.id.toString(),
                                                        );
                                                if (success) {
                                                  await cartProvider
                                                      .fetchCartItems();
                                                }
                                                Fluttertoast.showToast(
                                                  msg:
                                                      addToCartController
                                                          .message,
                                                );
                                              },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.primary,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            width * 0.03,
                                          ),
                                        ),
                                      ),
                                      child:
                                          isLoading
                                              ? SizedBox(
                                                height: width * 0.05,
                                                width: width * 0.05,
                                                child:
                                                    const CircularProgressIndicator(
                                                      color: Colors.white,
                                                      strokeWidth: 2,
                                                    ),
                                              )
                                              : Text(
                                                "Add to Cart",
                                                style: TextStyle(
                                                  color: AppColors.white,
                                                  fontSize: width * 0.035,
                                                ),
                                              ),
                                    );
                                  },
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
