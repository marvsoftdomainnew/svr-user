import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';
import 'package:svr/views/orders/billing_screen.dart';
import 'package:svr/widgets/custom_button.dart';
import '../../Constants/app_colors.dart';
import 'package:svr/models/response/services_response.dart' as services;

class ServiceDetail extends StatefulWidget {
  final services.Service service;
  const ServiceDetail({super.key, required this.service});

  @override
  State<ServiceDetail> createState() => _ServiceDetailState();
}

class _ServiceDetailState extends State<ServiceDetail> {
  final TextEditingController _commentController = TextEditingController();
  final int _maxWords = 100;
  int _currentWordCount = 0;

  int _wordCount(String text) {
    return text
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .length;
  }

  void _goToBillingScreen() {
    final comment = _commentController.text.trim();

    if (comment.isEmpty) {
      Fluttertoast.showToast(
        msg: "Please enter a comment before booking.",
        backgroundColor: AppColors.alertRed,
      );
      return;
    }
    final billingService = BillingServiceItem(
      service: widget.service,
      comment: comment,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BillingScreen(serviceItem: billingService),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Service Details",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 17.sp,
          ),
        ),
        backgroundColor: AppColors.primary,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8.0,
                  vertical: 8,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.primary.withOpacity(0.05),
                    border: Border.all(
                      color: AppColors.primary.withOpacity(0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.service.name,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.service.description ??
                            "No description provided.",
                        style: TextStyle(
                          color: AppColors.grey,
                          fontSize: 13.sp,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            "Price : ",
                            style: TextStyle(
                              fontSize: 15.sp,
                              // fontWeight: FontWeight.w600,
                              color: AppColors.confirmGreen,
                            ),
                          ),
                          Text(
                            "₹ ${widget.service.rate.replaceAll(RegExp(r'[^\d.]'), '')}",
                            style: TextStyle(
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.confirmGreen,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Text(
                      "Add Note",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: TextFormField(
                      controller: _commentController,
                      maxLines: 4,
                      maxLength: _maxWords,
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: AppColors.black,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Write your Notes here...',
                        hintStyle: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.grey,
                        ),
                        filled: true,
                        contentPadding: const EdgeInsets.all(16),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: AppColors.grey,
                            width: 1,
                          ),
                        ),
                      ),
                      onChanged: (text) {
                        final words = _wordCount(text);
                        setState(() => _currentWordCount = words);
                        if (words > _maxWords) {
                          Fluttertoast.showToast(
                            msg: "Maximum $_maxWords words allowed.",
                            backgroundColor: AppColors.alertRed,
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: CustomButton(
            text: "Book Service",
            onPressed: _goToBillingScreen,
            borderRadius: 100,
            fontSize: 15.sp,
            height: 40,
            width: double.infinity,
          ),
        ),
      ),
    );
  }
}

class BillingServiceItem {
  final services.Service service;
  final String comment;

  BillingServiceItem({required this.service, required this.comment});
}
