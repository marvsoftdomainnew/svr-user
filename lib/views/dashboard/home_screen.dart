import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/models/response/product_response.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/viewmodels/add_to_cart_provider.dart';
import 'package:svr/viewmodels/booked_service_list_provider.dart';
import 'package:svr/viewmodels/cart_item_list_controller.dart';
import 'package:svr/viewmodels/product_controller.dart';
import 'package:svr/viewmodels/services_controller.dart';
import 'package:svr/views/dashboard/product_details_screen.dart';
import 'package:svr/views/dashboard/show_all_products_screen.dart';
import 'package:svr/views/services/service_detail.dart';
import 'package:svr/views/services/service_screen.dart';
import 'package:svr/widgets/bookedservice_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<ProductProvider>().fetchProducts();
      context.read<CartItemController>().fetchCartItems();
      context.read<ServicesProvider>().fetchServices();
      context.read<BookedServiceListProvider>().fetchBookedServices();
    });
  }

  String formatDateTime(String isoString) {
    try {
      final dateTime =
          DateTime.parse(isoString).toLocal(); // convert to local time
      return DateFormat('dd-MM-yyyy').format(dateTime);
    } catch (e) {
      return isoString; // fallback agar parse fail ho
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 2,
        automaticallyImplyLeading: false,
        title: Text(
          "SVR",
          style: TextStyle(
            fontSize: width * 0.065, // responsive font
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: width * 0.03),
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
                  icon: Icon(
                    Icons.design_services,
                    color: Colors.white,
                    size: width * 0.05,
                  ),
                  label: Text(
                    "Book Services",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: width * 0.035,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03,
                      vertical: height * 0.007,
                    ),
                    side: const BorderSide(
                      // 👈 border ka color yahan set hota hai
                      color: AppColors.white,
                      width: 1.5,
                    ),
                    textStyle: TextStyle(fontSize: width * 0.03),
                  ),
                ),
                SizedBox(width: width * 0.03),
                InkWell(
                  onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
                  borderRadius: BorderRadius.circular(100),
                  child: CircleAvatar(
                    radius: width * 0.05,
                    backgroundColor: AppColors.lighterPrimary,
                    child: Icon(
                      Icons.person,
                      color: Colors.black,
                      size: width * 0.06,
                    ),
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
                  style: TextStyle(color: Colors.red, fontSize: width * 0.04),
                ),
              );
            } else if (provider.productList.isEmpty) {
              return Center(
                child: Text(
                  'No products available.',
                  style: TextStyle(fontSize: width * 0.04),
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                await provider.fetchProducts();
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    bannerHeader(width, height),

                    Consumer<BookedServiceListProvider>(
                      builder: (context, bookedProvider, _) {
                        if (bookedProvider.isLoading) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (bookedProvider.services.isEmpty) {
                          return const SizedBox.shrink();
                        }

                        final activeBookings =
                            bookedProvider.services
                                .where(
                                  (s) =>
                                      s.status.toLowerCase() != "completed" &&
                                      s.status.toLowerCase() != "cancelled",
                                )
                                .toList();

                        if (activeBookings.isEmpty) {
                          return const SizedBox.shrink();
                        }

                        final latestActive = activeBookings.first;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 12.0),
                              child: sectionTitle(
                                "Your Booked Services",
                                MediaQuery.of(context).size.width,
                              ),
                            ),
                            BookedServiceCard(
                              id: latestActive.id,
                              title: latestActive.service.name,
                              description: latestActive.service.description,
                              time: formatDateTime(latestActive.createdAt),
                              rate: latestActive.service.rate,
                              status: latestActive.status,
                            ),
                          ],
                        );
                      },
                    ),
                    sectionTitle(
                      "Quick Services",
                      width,
                      buttonText: "View All",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (_) => ServiceScreen(fromAddedButton: true),
                          ),
                        );
                      },
                    ),

                    SizedBox(
                      height: 120,
                      child: Consumer<ServicesProvider>(
                        builder: (context, serviceProvider, _) {
                          if (serviceProvider.isLoading) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          } else if (serviceProvider.errorMessage.isNotEmpty) {
                            return Center(
                              child: Text(serviceProvider.errorMessage),
                            );
                          } else if (serviceProvider.servicesList.isEmpty) {
                            return const Center(
                              child: Text("No services available."),
                            );
                          }

                          final services = serviceProvider.servicesList;
                          final int maxVisible = 4;
                          final int visibleCount = min(
                            services.length,
                            maxVisible,
                          );

                          return ListView.builder(
                            scrollDirection: Axis.horizontal,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount:
                                visibleCount + 1, // 4 services + 1 arrow card
                            itemBuilder: (context, index) {
                              if (index < visibleCount) {
                                final service = services[index];
                                return serviceCard(
                                  title: service.name,
                                  rate: service.rate,
                                  description: service.description ?? "",
                                  width: width,
                                  height: height,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) =>
                                                ServiceDetail(service: service),
                                      ),
                                    );
                                  },
                                );
                              } else {
                                // Arrow Card
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder:
                                            (_) => ServiceScreen(
                                              fromAddedButton: true,
                                            ),
                                      ),
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 6.5,
                                    ),
                                    child: Container(
                                      width: width * 0.3,
                                      margin: const EdgeInsets.only(right: 12),
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade200,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Center(
                                        child: Icon(
                                          Icons.arrow_forward_ios,
                                          size: 28,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }
                            },
                          );
                        },
                      ),
                    ),

                    sectionTitle(
                      "Our Products",
                      width,
                      buttonText: "View All",
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AllProductsScreen(),
                          ),
                        );
                      },
                    ),
                    horizontalProductList(provider.productList, width, height),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget sectionTitle(
    String text,
    double width, {
    String? buttonText,
    VoidCallback? onPressed,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: width * 0.04,
              fontWeight: FontWeight.w700,
            ),
          ),

          if (buttonText != null)
            TextButton(
              onPressed: onPressed,
              child: Text(
                buttonText,
                style: TextStyle(
                  fontSize: width * 0.035,
                  fontWeight: FontWeight.w600,
                  color: Colors.blue,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// Modern Banner
  Widget bannerHeader(double width, double height) {
    final bannerHeight = height * 0.25;

    return Container(
      margin: EdgeInsets.all(width * 0.02),
      height: bannerHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.06),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // // 🔹 Background image
          // Image.asset('lib/assets/images/On-Board img 3.png', fit: BoxFit.cover),
          Image.network(
            'https://media.licdn.com/dms/image/v2/C511BAQHrD9w5-duPUw/company-background_10000/company-background_10000/0/1584495789993/ropoint_cover?e=2147483647&v=beta&t=yfr2zPpjTSl5r4P6Le93dA6b93Yukaempyj5n2I4jLM',
            fit: BoxFit.cover,
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.2),
                  // Colors.black.withOpacity(0.3),
                  Colors.black.withOpacity(0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🔹 Glass-like inner card for text
          Center(
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.015,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.8),
                  width: 1,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Need RO Water Purifier Service?",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: width * 0.040,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: height * 0.008),
                  Text(
                    "We are available anytime for you",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.white.withOpacity(0.9),
                      fontSize: width * 0.03,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: height * 0.015),

                  // Call button
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.03,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orangeAccent,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orangeAccent.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      "Contact US : 9450902772",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: width * 0.04,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Horizontal Product List

  Widget horizontalProductList(
    List<Product> products,
    double width,
    double height,
  ) {
    final int maxVisible = 4; // kitne product dikhane hai
    final int visibleCount = min(products.length, maxVisible);

    return SizedBox(
      height: height * 0.34,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        scrollDirection: Axis.horizontal,
        itemCount: visibleCount + 1, // 4 product + 1 arrow
        separatorBuilder: (_, __) => SizedBox(width: width * 0.02),
        itemBuilder: (context, index) {
          if (index < visibleCount) {
            return productItem(products[index], width, height);
          } else {
            // Forward arrow item
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AllProductsScreen()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10.0),
                child: Container(
                  width: width * 0.25,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Icon(Icons.arrow_forward_ios, size: 30),
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }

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
        width: width * 0.45,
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
                height: height * 0.139,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal:  width * 0.025, vertical: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product.name,
                      maxLines: 2,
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
                    SizedBox(height: height * 0.005),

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

                    AnimatedSwitcher(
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
                                  minimumSize: Size(
                                    double.infinity,
                                    height * 0.04,
                                  ),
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
                                          width * 0.05,
                                        ),
                                      ),
                                      minimumSize: Size(
                                        double.infinity,
                                        height * 0.04,)
                                    ),
                                    child:
                                        isLoading
                                            ? SizedBox(
                                              height: width * 0.04,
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
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget serviceCard({
    required String title,
    required String rate,
    required String description,
    required double width,
    required double height,
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 14, bottom: 10), // 👈 yahan margin
      child: Material(
        color: Colors.white,
        elevation: 1, // 👈 adds shadow
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: width * 0.7,
            margin: const EdgeInsets.only(right: 14, bottom: 10),
            padding: EdgeInsets.symmetric(horizontal:  width * 0.03, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.038,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: height * 0.006),
                Text(
                  description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    // fontWeight: FontWeight.bold,
                    fontSize: width * 0.03,
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "₹$rate",
                      style: TextStyle(
                        color: Colors.orange.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: width * 0.032,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.003,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Book Now",
                        style: TextStyle(
                          color: Colors.blue.shade700,
                          fontSize: width * 0.028,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
