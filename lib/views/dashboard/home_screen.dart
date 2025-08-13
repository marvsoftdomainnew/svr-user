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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    Provider.of<CartItemController>(context, listen: false).fetchCartItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: false,
        elevation: 0,
        title: const Text(
          "SVR",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppColors.white,
            letterSpacing: 0.5,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.bookService,
                      arguments: {'fromAddedButton': true},
                    );
                  },
                  icon: const Icon(Icons.design_services, color: Colors.white),
                  label: const Text(
                    "Book Services",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    textStyle: const TextStyle(fontSize: 14),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ), // You could also use Spacer/Flexible/Expanded here if needed
                InkWell(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
                  borderRadius: BorderRadius.circular(100),
                  child: const CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.lighterPrimary,
                    child: Icon(Icons.person, color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Consumer<ProductProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (provider.errorMessage.isNotEmpty) {
              return Center(
                child: Text(
                  provider.errorMessage,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            } else if (provider.productList.isEmpty) {
              return const Center(child: Text('No products available.'));
            }

            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  bannerHeader(),
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Best-Selling Water Purifiers',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 250,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.productList.length,
                      itemBuilder:
                          (context, index) =>
                              productItem(provider.productList[index]),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text(
                      'Featured Water Purifiers',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 260,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.productList.length,
                      itemBuilder:
                          (context, index) =>
                              productItem(provider.productList[index]),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget bannerHeader() {
    return Container(
      margin: const EdgeInsets.all(5),
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
      child: Stack(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://media.licdn.com/dms/image/v2/C511BAQHrD9w5-duPUw/company-background_10000/company-background_10000/0/1584495789993/ropoint_cover?e=2147483647&v=beta&t=yfr2zPpjTSl5r4P6Le93dA6b93Yukaempyj5n2I4jLM',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.black.withOpacity(0.2),
            alignment: Alignment.center,
            padding: const EdgeInsets.all(16),
            child: const Text(
              'IF YOU NEED ANY RO WATER PURIFIER SOLUTION,\nWE ARE AVAILABLE FOR YOU\n\n09999988877',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget productItem(Product product) {
    final cartProvider = Provider.of<CartItemController>(context);
    final isInCart = cartProvider.cartItems.any(
      (item) => item.productId == product.id,
    );
    final screenWidth = MediaQuery.of(context).size.width;

    return Container(
      width: screenWidth * 0.45,
      margin: const EdgeInsets.symmetric(horizontal: 7),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProductDetailScreen(product: product),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Card(
          color: AppColors.white,
          elevation: 1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image:
                          product.productImage.isNotEmpty
                              ? NetworkImage(
                                '${ApiConstants.imageurl}/${product.productImage.first}',
                              )
                              : const NetworkImage(
                                    'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                                  )
                                  as ImageProvider,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  product.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${product.salePrice}',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (product.discount != "0.00" && product.discount != "0")
                      Text(
                        "Save ${product.discount}%",
                        style: const TextStyle(
                          // decoration: TextDecoration.lineThrough,
                          fontSize: 10,
                        ),
                      ),
                  ],
                ),
                const Spacer(),

                // ✅ Add / Added Button
                SizedBox(
                  width: double.infinity,
                  child:
                      isInCart
                          ? OutlinedButton.icon(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.cartscreen,
                                arguments: {'fromAddedButton': true},
                              );
                            },
                            icon: const Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            ),
                            label: const Text(
                              'Go to Cart',
                              style: TextStyle(color: Colors.green),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.green),
                            ),
                          )
                          : ElevatedButton(
                            onPressed: () async {
                              final addToCartController =
                                  Provider.of<AddToCartController>(
                                    context,
                                    listen: false,
                                  );

                              final success = await addToCartController
                                  .addToCart(product.id.toString());

                              if (success) {
                                // Refresh cart
                                await cartProvider.fetchCartItems();

                                Fluttertoast.showToast(
                                  msg: addToCartController.message,
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                );
                              } else {
                                Fluttertoast.showToast(
                                  msg: addToCartController.message,
                                  toastLength: Toast.LENGTH_SHORT,
                                  gravity: ToastGravity.BOTTOM,
                                  // content: Text(addToCartController.message),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                            ),
                            child: const Text(
                              'Add to Cart',
                              style: TextStyle(color: AppColors.white),
                            ),
                          ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
