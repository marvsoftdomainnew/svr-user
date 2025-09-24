import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/services_controller.dart';
import 'package:svr/viewmodels/warrenty_provider.dart';
import 'package:svr/views/services/service_detail.dart';
import 'package:svr/widgets/product_warenty_card.dart';
import 'package:svr/widgets/warrenty_claim_bottom_sheet.dart';

class ServiceScreen extends StatefulWidget {
  final bool fromAddedButton;

  const ServiceScreen({super.key, this.fromAddedButton = false});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  String selectedTab = "services"; // 👈 manual tab selection

  @override
  void initState() {
    super.initState();
    Provider.of<ServicesProvider>(context, listen: false).fetchServices();
    Provider.of<WarrantyProvider>(context, listen: false).fetchWarranties();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Services",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0.5,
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
              child:
                  selectedTab == "services"
                      ? _ServicesList()
                      : _ProductServicesSection(),
            ),
          ],
        ),
      ),
    );
  }

  /// Custom Tab Option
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
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.primary),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : AppColors.primary,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// ---------- Services Tab ----------
class _ServicesList extends StatelessWidget {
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
              style: const TextStyle(fontSize: 16, color: Colors.red),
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
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            service.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "₹${service.rate}",
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            service.description ?? "No description",
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios,
                      size: 16,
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

/// ---------- Product Services Tab ----------
class _ProductServicesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Consumer<WarrantyProvider>(
      builder: (context, warrantyProvider, _) {
        if (warrantyProvider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- Horizontal Warranty Cards ----------
            if (warrantyProvider.warranties.isNotEmpty) ...[
              Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.03,
                  top: screenHeight * 0.01,
                  bottom: screenHeight * 0.01,
                ),
                child: Text(
                  "Warranties",
                  style: TextStyle(
                    fontSize: screenWidth * 0.045, // responsive font
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(
                height: screenHeight * 0.22, // responsive height
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: warrantyProvider.warranties.length,
                  itemBuilder: (context, index) {
                    final warranty = warrantyProvider.warranties[index];
                    return WarrantyCard(
                      productName: warranty.product.name,
                      productPrice:
                          double.tryParse(warranty.product.salePrice) ?? 0,
                      warrantyStartDate: warranty.warrantyStartDate,
                      buttonText: "Claim Now",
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
                              ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],

            SizedBox(height: screenHeight * 0.02),

            Padding(
              padding: EdgeInsets.only(
                left: screenWidth * 0.03,
                bottom: screenHeight * 0.01,
              ),
              child: Text(
                "Free Product Services",
                style: TextStyle(
                  fontSize: screenWidth * 0.045, // responsive font
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Expanded(
              child: ListView.builder(
                itemCount: warrantyProvider.warranties.length, // ✅ Fix
                itemBuilder: (context, index) {
                  final warranty = warrantyProvider.warranties[index];

                  return WarrantyCard(
                    productName: warranty.product.name,
                    productPrice:
                        double.tryParse(warranty.product.salePrice) ?? 0,
                    warrantyStartDate: warranty.warrantyStartDate,
                    buttonText: "Redeem",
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
                            ),
                      );
                    },
                  );

                  // Container(
                  //   margin: EdgeInsets.symmetric(vertical: screenHeight * 0.01),
                  //   padding: EdgeInsets.all(screenWidth * 0.035),
                  //   decoration: BoxDecoration(
                  //     color: Colors.white,
                  //     borderRadius: BorderRadius.circular(screenWidth * 0.03),
                  //     boxShadow: [
                  //       BoxShadow(
                  //         color: Colors.black12.withOpacity(0.05),
                  //         blurRadius: screenWidth * 0.02,
                  //       ),
                  //     ],
                  //   ),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //     children: [
                  //       Text(
                  //         "Free Service #${index + 1}",
                  //         style: TextStyle(fontSize: screenWidth * 0.04),
                  //       ),
                  //       Icon(
                  //         Icons.build,
                  //         color: AppColors.primary,
                  //         size: screenWidth * 0.06,
                  //       ),
                  //     ],
                  //   ),
                  // );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
