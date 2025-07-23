import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:svr/models/response/services_response.dart';
import 'package:svr/viewmodels/book_services_controller.dart';
import 'package:svr/widgets/custom_button.dart';

import '../../Constants/app_colors.dart';

class ServiceDetail extends StatefulWidget {
  final Service service;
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text(
          "Service Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.primary,
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image placeholder
              // Container(
              //   height: 180,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(12),
              //     color: Colors.grey.shade200,
              //     image: widget.service.imageUrl != null && widget.service.imageUrl!.isNotEmpty
              //         ? DecorationImage(
              //             image: NetworkImage(widget.service.imageUrl!),
              //             fit: BoxFit.cover,
              //           )
              //         : const DecorationImage(
              //             image: AssetImage("assets/images/placeholder_service.png"),
              //             fit: BoxFit.cover,
              //           ),
              //   ),
              // ),
              const SizedBox(height: 16),

              // Service info
              Text(
                widget.service.name,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                widget.service.description ?? "No description provided.",
                style: TextStyle(color: Colors.grey[700], fontSize: 14),
              ),
              const SizedBox(height: 12),
              Text(
                "Price: ₹${widget.service.rate.replaceAll(RegExp(r'[^\d.]'), '')}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 24),

              // Comment Section
              const Text(
                "Add Comment",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _commentController,
                maxLines: 4,
                maxLength: 100, // Approx. 100 words
                decoration: InputDecoration(
                  hintText: 'Write your comment here...',
                  fillColor: Colors.white,
                  filled: true,
                  contentPadding: const EdgeInsets.all(16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                onChanged: (text) {
                  final words = _wordCount(text);
                  setState(() => _currentWordCount = words);
                  if (words > _maxWords) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Maximum 100 words allowed."),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                },
              ),
           
           
            ],
          ),
        ),
      ),

      // Sticky Bottom Button
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: CustomButton(
            text: "Book Service",

            onPressed: () async {
              final comment = _commentController.text.trim();

              if (comment.isEmpty) {
                Fluttertoast.showToast(
                  msg: "Please enter a comment before booking.",
                  backgroundColor: AppColors.alertRed,
                );

                // ScaffoldMessenger.of(context).showSnackBar(
                //   const SnackBar(
                //     content: Text("Please enter a comment before booking."),
                //     backgroundColor: Colors.red,
                //   ),
                // );
                return; // stop further execution
              }

              final bookingProvider = Provider.of<ServicesBookingProvider>(
                context,
                listen: false,
              );

              showDialog(
                context: context,
                barrierDismissible: false,
                builder:
                    (_) => const Center(child: CircularProgressIndicator()),
              );

              await bookingProvider.bookService(
                serviceId: widget.service.id,
                description: comment,
              );

              Navigator.pop(context); // Close loading dialog

              if (bookingProvider.errorMessage.isNotEmpty) {
                Fluttertoast.showToast(
                  msg: bookingProvider.errorMessage,
                  backgroundColor: AppColors.alertRed,
                );
              } else {
                Fluttertoast.showToast(
                  msg:
                      bookingProvider.bookingResponse?.message ??
                      'Service booked!',
                  backgroundColor: Colors.green,
                );
                Navigator.pop(context); 
              }
            },

            borderRadius: 12,
            height: 50,
            width: double.infinity,
          ),
        ),
      ),
    );
  }
}
