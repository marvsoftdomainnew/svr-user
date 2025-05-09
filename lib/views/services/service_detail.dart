import 'package:flutter/material.dart';
import 'package:svr/widgets/custom_button.dart';

import '../../Constants/app_colors.dart';

class ServiceDetail extends StatefulWidget {
  final Map<String, String> service;

  const ServiceDetail({super.key, required this.service});

  @override
  State<ServiceDetail> createState() => _ServiceDetailState();
}

class _ServiceDetailState extends State<ServiceDetail> {
  final TextEditingController _commentController = TextEditingController();
  final int _maxWords = 100;

  int _wordCount(String text) {
    return text.trim().split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Service Detail", style: TextStyle(color: AppColors.black)),
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        elevation: 1,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.service['name']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        )),
                    const SizedBox(height: 8),
                    Text(widget.service['description']!,
                        style: const TextStyle(fontSize: 14)),
                    const SizedBox(height: 8),
                    Text(
                      "Price: ₹${widget.service['price']!.replaceAll(RegExp(r'[^\d.]'), '')}",
                      style: const TextStyle(
                          fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Comment input section
            const Align(
              alignment: Alignment.centerLeft,
              child: Text("Add Comment (optional)", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _commentController,
              maxLines: 4,
              maxLength: 600, // Approx. 100 words
              decoration: InputDecoration(
                hintText: 'Write your comment (max 100 words)',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onChanged: (text) {
                final words = _wordCount(text);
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
            const Spacer(),

            // Full-width Book button
            CustomButton(
              text: "Book Service",
              onPressed: () {
                // Handle booking logic
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Service Booked!")),
                );
              },
              borderRadius: 12,
              height: 48,
              width: double.infinity,
            ),
          ],
        ),
      ),
    );
  }
}
