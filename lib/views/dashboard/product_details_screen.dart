import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/Constants/api_constants.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/roots/app_routes.dart';
import 'package:svr/viewmodels/add_to_cart_provider.dart';
import 'package:svr/viewmodels/cart_item_list_controller.dart';
import 'package:svr/viewmodels/product_details_controller.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  int _currentImageIndex = 0;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  bool _isAddingToCart = false; // 🔹 Loading state

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:
          (_) =>
              ProductDetailsController()..fetchProductDetails(widget.productId),
      child: Consumer<ProductDetailsController>(
        builder: (context, controller, _) {
          if (controller.isLoading) return _buildLoadingScreen();
          if (controller.errorMessage != null)
            return _buildErrorScreen(controller.errorMessage!);

          final product = controller.productDetails!;
          final images =
              product.productImages.isNotEmpty
                  ? product.productImages
                      .map<String>(
                        (img) => '${ApiConstants.imageurl}/${img.image}',
                      )
                      .toList()
                  : [
                    'https://www.irawaters.net/assets/images/products/parashu-ultra-secure.jpg',
                  ];

          return Scaffold(
            backgroundColor: Colors.grey.shade50,
            appBar: AppBar(
              backgroundColor: AppColors.primary,
              elevation: 0,
              title: Text(
                product.name,
                style:  TextStyle(
                  color: AppColors.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            body: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 5),

                    _buildImageCarousel(images),
                    const SizedBox(height: 20),
                    _buildProductInfo(product),
                  ],
                ),
              ),
            ),
            bottomNavigationBar: _buildBottomBar(product),
          );
        },
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation(AppColors.primary),
            ),
            const SizedBox(height: 16),
            Text(
              'Loading product details...',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorScreen(String errorMessage) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.primary),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
            const SizedBox(height: 16),
            Text(
              'Oops! Something went wrong',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Text(
                errorMessage,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCarousel(List<String> images) {
    return Stack(
      children: [
        CarouselSlider.builder(
          itemCount: images.length,
          itemBuilder:
              (context, index, realIndex) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    images[index],
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
          options: CarouselOptions(
            height: 250,
            viewportFraction: 1.0, // full-width image
            enableInfiniteScroll: images.length > 0,
            onPageChanged:
                (index, reason) => setState(() => _currentImageIndex = index),
          ),
        ),
        if (images.length > 0)
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.length,
                (index) => Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        _currentImageIndex == index
                            ? Colors.white
                            : Colors.white38,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProductInfo(dynamic product) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            product.name,
            style:  TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          _buildPriceSection(product),
           SizedBox(height: 2.h),
          _buildDescriptionSection(product),
           SizedBox(height: 2.h),
          _buildSpecificationsSection(product),
           SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _buildPriceSection(dynamic product) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withOpacity(0.1),
            AppColors.accentGreen.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '₹${product.salePrice}',
                style:  TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accentGreen,
                ),
              ),
              if (product.discount != "0" && product.discount != "0.00")
                Text(
                  'You save ${product.discount}%',
                  style: TextStyle(fontSize: 14.sp, color: AppColors.accentGreen),
                ),
            ],
          ),
          const Spacer(),
          if (product.discount != "0" && product.discount != "0.00")
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accentGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                '${product.discount}% OFF',
                style:  TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14.sp,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(dynamic product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Product Description', Icons.description),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Text(
            product.description ?? 'No description available.',
            style:  TextStyle(fontSize: 13.sp, color: AppColors.darkGrey),
          ),
        ),
      ],
    );
  }

  Widget _buildSpecificationsSection(dynamic product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('Specifications', Icons.list_alt),
         SizedBox(height: 3.w),
        Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children:
                product.specifications.asMap().entries.map<Widget>((entry) {
                  final index = entry.key;
                  final spec = entry.value;
                  final isLast = index == product.specifications.length - 1;
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      border:
                          isLast
                              ? null
                              : Border(
                                bottom: BorderSide(
                                  color: Colors.grey.shade300,
                                  width: 0.5,
                                ),
                              ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 6,
                            child: Text(
                              spec.title,
                              style: TextStyle(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                                color: AppColors.darkGrey,
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            flex: 4,
                            child: Text(
                              spec.detail,
                              style:  TextStyle(fontSize: 13.sp),
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary, size: 14.sp),
        ),
         SizedBox(width: 1.h),
        Text(
          title,
          style:  TextStyle(
            fontSize: 15.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(dynamic product) {
    return Consumer<CartItemController>(
      builder: (context, cartProvider, _) {
        final isInCart = cartProvider.cartItems.any(
          (item) => item.productId == product.id,
        );
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(25)),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 25,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: SafeArea(
            child:
                isInCart
                    ? _buildGoToCartButton()
                    : _buildAddToCartButton(product, cartProvider),
          ),
        );
      },
    );
  }

  Widget _buildGoToCartButton() {
    return OutlinedButton.icon(
      onPressed: () => Navigator.pushNamed(context, AppRoutes.cartscreen),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.green, width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        minimumSize: const Size(double.infinity, 40),
      ),
      icon:  Icon(Icons.check_circle, color: Colors.green, size: 15.sp),
      label:  Text(
        'Go to Cart',
        style: TextStyle(
          color: Colors.green,
          fontSize: 15.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildAddToCartButton(
    dynamic product,
    CartItemController cartProvider,
  ) {
    return ElevatedButton(
      onPressed:
          _isAddingToCart
              ? null
              : () => _handleAddToCart(product, cartProvider),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        minimumSize: const Size(double.infinity, 40),
        elevation: 2,
      ),
      child:
          _isAddingToCart
              ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
              : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children:  [
                  Icon(Icons.shopping_cart, color: Colors.white, size: 16.sp),
                  SizedBox(width: 8),
                  Text(
                    "Add to Cart",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
    );
  }

  // ---------------- Handle Add to Cart ----------------
  Future<void> _handleAddToCart(
    dynamic product,
    CartItemController cartProvider,
  ) async {
    setState(() {
      _isAddingToCart = true; // 🔹 Start loading
    });

    final addToCartController = Provider.of<AddToCartController>(
      context,
      listen: false,
    );

    try {
      final success = await addToCartController.addToCart(product.id);

      if (success) {
        await cartProvider.fetchCartItems();
        Fluttertoast.showToast(
          msg: addToCartController.message,
          backgroundColor: Colors.green,
          textColor: Colors.white,
        );
      } else {
        Fluttertoast.showToast(
          msg: addToCartController.message,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Failed to add item to cart.',
        backgroundColor: Colors.red,
        textColor: Colors.white,
      );
    } finally {
      if (mounted) {
        setState(() {
          _isAddingToCart = false; // 🔹 Stop loading
        });
      }
    }
  }
}
