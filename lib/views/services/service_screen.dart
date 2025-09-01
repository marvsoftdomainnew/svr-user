import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/Constants/app_colors.dart';
import 'package:svr/viewmodels/services_controller.dart';
import 'package:svr/views/services/service_detail.dart';
import 'package:svr/widgets/product_warenty_card.dart';

import '../../widgets/warrenty_claim_bottom_sheet.dart';

class ServiceScreen extends StatefulWidget {
  final bool fromAddedButton;

  const ServiceScreen({super.key, this.fromAddedButton = false});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ServicesProvider>(context, listen: false).fetchServices();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Our Services",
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
            // 🔥 Horizontal Warranty Cards
            SizedBox(
              height: 210,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  WarrantyCard(
                    productName: "Water Purifier X100",
                    productPrice: 12999,
                    warrantyStartDate: "2024-08-01",
                    lastServiceDate: "2025-07-15",
                    remainingServices: 3,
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
                              productName:
                                  "Water Purifier X100", // pass dynamically
                            ),
                      );
                    },
                  ),
                  WarrantyCard(
                    productName: "AC Split 1.5 Ton",
                    productPrice: 35999,
                    warrantyStartDate: "2024-05-10",
                    lastServiceDate: "2025-07-01",
                    remainingServices: 2,
                    buttonText: "Claim Now", // 👈 user decides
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
                              productName:
                                  "Water Purifier X100", // pass dynamically
                            ),
                      );
                    },
                  ),
                  WarrantyCard(
                    productName: "Washing Machine Pro",
                    productPrice: 22999,
                    warrantyStartDate: "2023-12-20",
                    lastServiceDate: "2025-06-25",
                    remainingServices: 1,
                    buttonText: "Claim Now", // 👈 user decides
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
                              productName:
                                  "Water Purifier X100", // pass dynamically
                            ),
                      );
                    },
                  ),
                ],
              ),
            ),

            Expanded(
              child: Consumer<ServicesProvider>(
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    itemCount: provider.servicesList.length,
                    itemBuilder: (context, index) {
                      final service = provider.servicesList[index];

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder:
                                      (_) => ServiceDetail(service: service),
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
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
                                          service.description ??
                                              "No description",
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
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
