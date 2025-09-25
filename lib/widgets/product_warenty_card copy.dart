import 'package:flutter/material.dart';

import '../Constants/app_colors.dart';

class WarrantyCard extends StatelessWidget {
  final String productName;
  final double productPrice;
  final String? warrantyStartDate;
  final String? warrantyStartLabel;
  final String? lastServiceDate;
  final String? lastServiceLabel;
  final int? remainingServices;
  final String? remainingServicesLabel;
  final String buttonText;
  final VoidCallback onClaim;
  final VoidCallback? onInfoTap;

  const WarrantyCard({
    super.key,
    required this.productName,
    required this.productPrice,
    this.warrantyStartDate,
    this.warrantyStartLabel,
    this.lastServiceDate,
    this.lastServiceLabel,
    this.remainingServices,
    this.remainingServicesLabel,
    required this.buttonText,
    required this.onClaim,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool hasFreeServices = remainingServices != null && remainingServices! > 0;

    return Container(
      width: width * 0.94,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            AppColors.darkprimary,
            AppColors.primary,
            AppColors.primary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: const [0.0, 0.6, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: 0,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Decorative background pattern
            _buildBackgroundPattern(),
            
            // Main content
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderSection(hasFreeServices),
                  const SizedBox(height: 16),
                  _buildWarrantyInfo(),
                  const SizedBox(height: 16),
                  _buildBottomSection(hasFreeServices),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundPattern() {
    return Positioned(
      top: -50,
      right: -50,
      child: Container(
        width: 150,
        height: 150,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.05),
        ),
      ),
    );
  }

  Widget _buildHeaderSection(bool hasFreeServices) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product name with premium styling
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.verified_user,
                      size: 16,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        productName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Price positioned based on services availability
              if (!hasFreeServices) ...[
                const SizedBox(height: 8),
                _buildPriceDisplay(),
              ],
            ],
          ),
        ),
        
        const SizedBox(width: 12),
        
        // Right side element (price or info icon)
        if (hasFreeServices)
          _buildPriceDisplay()
        else
          _buildInfoButton(),
      ],
    );
  }

  Widget _buildPriceDisplay() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.currency_rupee,
            size: 16,
            color: Colors.yellowAccent.shade200,
          ),
          const SizedBox(width: 2),
          Text(
            productPrice.toStringAsFixed(2),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.yellowAccent.shade200,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoButton() {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onInfoTap,
        borderRadius: BorderRadius.circular(8),
        child: Icon(
          Icons.info_outline,
          color: Colors.white.withOpacity(0.9),
          size: 22,
        ),
      ),
    );
  }

  Widget _buildWarrantyInfo() {
    List<Widget> infoWidgets = [];
    
    if (warrantyStartDate != null) {
      infoWidgets.add(_buildInfoRow(
        Icons.calendar_today_rounded,
        "${warrantyStartLabel ?? "Warranty Start"}: $warrantyStartDate",
      ));
    }
    
    if (lastServiceDate != null) {
      if (infoWidgets.isNotEmpty) {
        infoWidgets.add(const SizedBox(height: 12));
      }
      infoWidgets.add(_buildInfoRow(
        Icons.build_circle_outlined,
        "${lastServiceLabel ?? "Last Service"}: $lastServiceDate",
      ));
    }
    
    return Column(children: infoWidgets);
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              icon,
              size: 16,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.95),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection(bool hasFreeServices) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (hasFreeServices) ...[
          Expanded(child: _buildServicesChip()),
          const SizedBox(width: 12),
        ] else
          const Spacer(),
        
        _buildClaimButton(),
      ],
    );
  }

  Widget _buildServicesChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              Icons.card_giftcard,
              size: 16,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              "${remainingServicesLabel ?? "Free Services Left"}: $remainingServices",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white.withOpacity(0.95),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildClaimButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onClaim,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: AppColors.darkprimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          minimumSize: const Size(0, 44),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.security,
              size: 18,
              color: AppColors.darkprimary,
            ),
            const SizedBox(width: 6),
            Text(
              buttonText,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.darkprimary,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}