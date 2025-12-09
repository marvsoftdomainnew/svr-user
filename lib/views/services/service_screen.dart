import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/services_controller.dart';
import 'package:svr/viewmodels/warrenty_provider.dart';
import 'package:svr/views/services/service_detail.dart';
import 'package:svr/widgets/product_warenty_card.dart';
import 'package:svr/widgets/warrenty_claim_bottom_sheet.dart';

import '../../viewmodels/free_service_balance_controller.dart';
import '../../viewmodels/redeem_freeservice_controller.dart';
import '../../widgets/service_info_bottomsheet.dart';

class ServiceScreen extends StatefulWidget {
  final bool fromAddedButton;

  const ServiceScreen({super.key, this.fromAddedButton = false});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  String selectedTab = "services";
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final servicesProvider = Provider.of<ServicesProvider>(
        context,
        listen: false,
      );
      final warrantyProvider = Provider.of<WarrantyProvider>(
        context,
        listen: false,
      );

      servicesProvider.fetchServices();
      warrantyProvider.fetchWarranties();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Services",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 17.sp,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        automaticallyImplyLeading: widget.fromAddedButton,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // ---------- Custom Tabs ----------
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  _tabOption("Services", "services"),
                  const SizedBox(width: 12),
                  _tabOption("Product Services", "product"),
                ],
              ),
            ),

            // ---------- Tab Content ----------
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                transitionBuilder:
                    (child, animation) => FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0.1, 0),
                          end: Offset.zero,
                        ).animate(animation),
                        child: child,
                      ),
                    ),
                child:
                    selectedTab == "services"
                        ? _ServicesList(key: const ValueKey('services'))
                        : ProductServicesSection(
                          key: const ValueKey('product'),
                        ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabOption(String label, String mode) {
    final isSelected = selectedTab == mode;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = mode;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.primary),
          ),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.primary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                fontSize: isSelected ? 15.sp : 14.sp,
              ),
              child: Text(label),
            ),
          ),
        ),
      ),
    );
  }
}

class _ServicesList extends StatelessWidget {
  const _ServicesList({Key? key}) : super(key: key); // <-- add this

  @override
  Widget build(BuildContext context) {
    return Consumer<ServicesProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.errorMessage.isNotEmpty) {
          return Center(
            child: Text(
              provider.errorMessage,
              style: const TextStyle(fontSize: 16, color: AppColors.grey),
            ),
          );
        }

        if (provider.servicesList.isEmpty) {
          return const Center(
            child: Text(
              "No services available",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: provider.servicesList.length,
          itemBuilder: (context, index) {
            final service = provider.servicesList[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ServiceDetail(service: service),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.primary.withOpacity(0.05),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.name,
                            maxLines: 1,
                            style:  TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                           SizedBox(height: 2.w),
                          Text(
                            "₹${service.rate}",
                            style:  TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ),
                           SizedBox(height: 2.w),
                          Text(
                            service.description ?? "No description",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style:  TextStyle(
                              fontSize: 13.sp,
                              color: AppColors.textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                     Icon(
                      Icons.arrow_forward_ios,
                      size: 17.sp,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class ProductServicesSection extends StatelessWidget {
    const ProductServicesSection({Key? key}) : super(key: key); // <-- add this

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final warrantyProvider = Provider.of<WarrantyProvider>(context);
    final freeServiceController = Provider.of<FreeServiceBalanceController>(
      context,
      listen: false,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (freeServiceController.balanceResponse == null &&
          !freeServiceController.isLoading) {
        freeServiceController.fetchBalance();
      }
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (warrantyProvider.warranties.isNotEmpty) ...[
          Padding(
            padding: EdgeInsets.only(
              left: screenWidth * 0.03,
              top: screenHeight * 0.01,
            ),
            child: Text(
              "Warranties",
              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(
            height: 21.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: warrantyProvider.warranties.length,
              itemBuilder: (context, index) {
                final warranty = warrantyProvider.warranties[index];
                return WarrantyCard(
                  productName: warranty.product.name,
                  productPrice:
                      double.tryParse(warranty.product.salePrice) ?? 0,
                  warrantyStartLabel: "Starts On",
                  warrantyStartDate: warranty.warrantyStartDate,
                  lastServiceLabel: "Ends On",
                  lastServiceDate: warranty.warrantyEndDate,
                  buttonText: "Claim Now",
                  onInfoTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder:
                          (context) => ServiceInfoBottomSheet(
                            productName: warranty.product.name,
                            warrantyDescription:
                                warranty.warrantyPolicy.description,
                            termsAndConditions:
                                warranty.warrantyPolicy.termsAndConditions,
                          ),
                    );
                  },
                  onClaim: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.white,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder:
                          (context) => ClaimBottomSheet(
                            productName: warranty.product.name,
                            warrentyId:warranty.warrantyPolicyId,
                            productId: warranty.productId,
                            purchaseDate: warranty.purchaseDate, 
                            orderId: warranty.orderId,    
                          ),
                    );
                  },
                );
              },
            ),
          ),
        ],
        SizedBox(height: 2.h),
        Padding(
          padding: EdgeInsets.only(left: screenWidth * 0.03),
          child: Text(
            "Free Product Services",
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
          ),
        ),

        Expanded(
          child: Consumer<FreeServiceBalanceController>(
            builder: (context, controller, _) {
              if (controller.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.errorMessage != null) {
                return Center(
                  child: Text(
                    controller.errorMessage!,
                    style: const TextStyle(fontSize: 16, color: AppColors.grey),
                  ),
                );
              }

              final freeServices = controller.balanceResponse?.data;

              if (freeServices == null || freeServices.services == 0) {
                return const Center(
                  child: Text(
                    "No free services available",
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                );
              }

              return ListView.builder(
                itemCount: freeServices.services,
                itemBuilder: (context, index) {
                  final product = freeServices.product;
                  final freeServiceStartDate =
                      DateTime.tryParse(
                        freeServices.createdAt,
                      )?.toLocal().toString().split(' ')[0] ??
                      "";
                  final lastRedeemedDate =
                      DateTime.tryParse(
                        freeServices.updatedAt,
                      )?.toLocal().toString().split(' ')[0] ??
                      "";

                  final redeemController =
                      Provider.of<RedeemFreeServiceController>(context);

                  return WarrantyCard(
                    productName: product.name,
                    productPrice: double.tryParse(product.salePrice) ?? 0,
                    warrantyStartLabel: "Service Start",
                    warrantyStartDate: freeServiceStartDate,
                    lastServiceLabel: "Redeemed On",
                    lastServiceDate: lastRedeemedDate,
                    remainingServices: freeServices.services,
                    buttonText:
                        redeemController.isLoading ? "" : "Redeem Service",
                    onClaimAsync: () async {
                      await redeemController.redeemService(freeServices.id);

                      if (redeemController.error != null) {
                        Fluttertoast.showToast(
                          msg: "Error: ${redeemController.error}",
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                        );
                      } else if (redeemController.response != null) {
                        Fluttertoast.showToast(
                          msg: redeemController.response!.message,
                          toastLength: Toast.LENGTH_SHORT,
                          gravity: ToastGravity.BOTTOM,
                        );

                        final freeServiceController =
                            Provider.of<FreeServiceBalanceController>(
                              context,
                              listen: false,
                            );
                        freeServiceController.fetchBalance();
                      }
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
