import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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
  String selectedTab = "services"; // 👈 manual tab selection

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
                      : ProductServicesSection(),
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

class ProductServicesSection extends StatelessWidget {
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
        // ---------------- Warranties (Horizontal Scroll) ----------------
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
                fontSize: screenWidth * 0.045,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: screenHeight * 0.219,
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
                          ),
                    );
                  },
                );
              },
            ),
          ),
        ],

        SizedBox(height: screenHeight * 0.02),

        // ---------------- Free Product Services Header ----------------
        Padding(
          padding: EdgeInsets.only(
            left: screenWidth * 0.03,
            bottom: screenHeight * 0.01,
          ),
          child: Text(
            "Free Product Services",
            style: TextStyle(
              fontSize: screenWidth * 0.045,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // ---------------- Free Product Services (Vertical Scroll) ----------------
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
                    style: const TextStyle(fontSize: 16, color: Colors.red),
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
                // padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: freeServices.services,
                // itemCount: 5,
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
                    warrantyStartLabel: "Free Service Start",
                    warrantyStartDate: freeServiceStartDate,
                    lastServiceLabel: "Last Redeemed On",
                    lastServiceDate: lastRedeemedDate,
                    remainingServices: freeServices.services,
                    buttonText:
                        redeemController.isLoading ? "" : "Redeem Service",
                    onClaimAsync: () async {
                      await redeemController.redeemService("SERVICE_ID");

                      if (redeemController.error != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Error: ${redeemController.error}"),
                          ),
                        );
                      } else if (redeemController.response != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(redeemController.response!.message),
                          ),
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

/// ---------- Product Services Tab ----------
// class _ProductServicesSection extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     final warrantyProvider = Provider.of<WarrantyProvider>(context);
//     final freeServiceController = Provider.of<FreeServiceBalanceController>(
//       context,
//       listen: false,
//     );

//     // Fetch free services if not already fetched
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (freeServiceController.balanceResponse == null &&
//           !freeServiceController.isLoading) {
//         freeServiceController.fetchBalance();
//       }
//     });

//     return SingleChildScrollView(
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // ---------- Warranties Section ----------
//           if (warrantyProvider.warranties.isNotEmpty) ...[
//             Padding(
//               padding: EdgeInsets.only(
//                 left: screenWidth * 0.03,
//                 top: screenHeight * 0.01,
//                 bottom: screenHeight * 0.01,
//               ),
//               child: Text(
//                 "Warranties",
//                 style: TextStyle(
//                   fontSize: screenWidth * 0.045,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             SizedBox(
//               height: screenHeight * 0.231,
//               child: ListView.builder(
//                 scrollDirection: Axis.horizontal,
//                 // itemCount: warrantyProvider.warranties.length,
//                 itemCount: 5,
//                 itemBuilder: (context, index) {
//                   final warranty = warrantyProvider.warranties[index];
//                   return WarrantyCard(
//                     productName: warranty.product.name,
//                     productPrice:
//                         double.tryParse(warranty.product.salePrice) ?? 0,
//                     warrantyStartLabel: "Starts On",
//                     warrantyStartDate: warranty.warrantyStartDate,
//                     lastServiceLabel: "Ends On",
//                     lastServiceDate: warranty.warrantyEndDate,
//                     buttonText: "Claim Now",
//                     onInfoTap: () {
//                       showModalBottomSheet(
//                         context: context,
//                         isScrollControlled: true,
//                         backgroundColor: Colors.white,
//                         shape: const RoundedRectangleBorder(
//                           borderRadius: BorderRadius.vertical(
//                             top: Radius.circular(20),
//                           ),
//                         ),
//                         builder:
//                             (context) => ServiceInfoBottomSheet(
//                               productName: warranty.product.name,
//                               warrantyDescription:
//                                   warranty.warrantyPolicy.description,
//                               termsAndConditions:
//                                   warranty.warrantyPolicy.termsAndConditions,
//                             ),
//                       );
//                     },
//                     onClaim: () {
//                       showModalBottomSheet(
//                         context: context,
//                         isScrollControlled: true,
//                         backgroundColor: Colors.white,
//                         shape: const RoundedRectangleBorder(
//                           borderRadius: BorderRadius.vertical(
//                             top: Radius.circular(20),
//                           ),
//                         ),
//                         builder:
//                             (context) => ClaimBottomSheet(
//                               productName: warranty.product.name,
//                             ),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ],

//           SizedBox(height: screenHeight * 0.02),

//           Padding(
//             padding: EdgeInsets.only(
//               left: screenWidth * 0.03,
//               bottom: screenHeight * 0.01,
//             ),
//             child: Text(
//               "Free Product Services",
//               style: TextStyle(
//                 fontSize: screenWidth * 0.045,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),

//           Consumer<FreeServiceBalanceController>(
//             builder: (context, controller, _) {
//               if (controller.isLoading) {
//                 return const Center(child: CircularProgressIndicator());
//               }

//               if (controller.errorMessage != null) {
//                 return Center(
//                   child: Text(
//                     controller.errorMessage!,
//                     style: const TextStyle(fontSize: 16, color: Colors.red),
//                   ),
//                 );
//               }

//               final freeServices = controller.balanceResponse?.data;

//               if (freeServices == null) {
//                 return const Center(
//                   child: Text(
//                     "No free services available",
//                     style: TextStyle(fontSize: 16, color: Colors.grey),
//                   ),
//                 );
//               }
//               return ListView.builder(
//                 physics: const NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 // itemCount: freeServices.services,
//                 itemCount: 5,
//                 itemBuilder: (context, index) {
//                   final product = freeServices.product;
//                   final freeServiceStartDate =
//                       DateTime.tryParse(
//                         freeServices.createdAt,
//                       )?.toLocal().toString().split(' ')[0] ??
//                       "";
//                   final lastRedeemedDate =
//                       DateTime.tryParse(
//                         freeServices.updatedAt,
//                       )?.toLocal().toString().split(' ')[0] ??
//                       "";

//                   final redeemController =
//                       Provider.of<RedeemFreeServiceController>(context);

//                   return WarrantyCard(
//                     productName: product.name,
//                     productPrice: double.tryParse(product.salePrice) ?? 0,
//                     warrantyStartLabel: "Free Service Start",
//                     warrantyStartDate: freeServiceStartDate,
//                     lastServiceLabel: "Last Redeemed On",
//                     lastServiceDate: lastRedeemedDate,
//                     remainingServices: freeServices.services,
//                     buttonText:
//                         redeemController.isLoading ? "" : "Redeem Service",
//                     onClaimAsync: () async {
//                       final redeemController =
//                           Provider.of<RedeemFreeServiceController>(
//                             context,
//                             listen: false,
//                           );

//                       await redeemController.redeemService("SERVICE_ID");

//                       if (redeemController.error != null) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text("Error: ${redeemController.error}"),
//                           ),
//                         );
//                       } else if (redeemController.response != null) {
//                         ScaffoldMessenger.of(context).showSnackBar(
//                           SnackBar(
//                             content: Text(redeemController.response!.message),
//                           ),
//                         );

//                         // Refresh free service balance
//                         final freeServiceController =
//                             Provider.of<FreeServiceBalanceController>(
//                               context,
//                               listen: false,
//                             );
//                         freeServiceController.fetchBalance();
//                       }
//                     },
//                   );
//                 },
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
