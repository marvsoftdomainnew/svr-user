import 'package:flutter/material.dart';
import 'package:svr/views/services/service_detail.dart';
import 'package:svr/widgets/custom_button.dart';

import '../../Constants/app_colors.dart';

class ServiceScreen extends StatefulWidget {
  const ServiceScreen({super.key});

  @override
  State<ServiceScreen> createState() => _ServiceScreenState();
}

class _ServiceScreenState extends State<ServiceScreen> {
  final List<Map<String, String>> mockServices = [
    {
      'name': 'RO Installation',
      'price': '\$50',
      'description': 'Professional installation of your new RO water purifier at home or office.'
    },
    {
      'name': 'RO Uninstallation',
      'price': '\$30',
      'description': 'Safe and efficient removal of existing RO water purifier systems.'
    },
    {
      'name': 'RO Filter Replacement',
      'price': '\$45',
      'description': 'Includes replacement of sediment, carbon, and membrane filters for clean water.'
    },
    {
      'name': 'RO Full Service',
      'price': '\$55',
      'description': 'Complete RO unit servicing including cleaning and filter checks.'
    },
    {
      'name': 'RO Repair',
      'price': '\$35',
      'description': 'Fixes for common RO issues like low pressure, leakages, or noise.'
    },
    {
      'name': 'Annual Maintenance Contract (AMC)',
      'price': '\$120',
      'description': 'Covers 3 full services and emergency visits for one year.'
    },
    {
      'name': 'RO Leakage Fix',
      'price': '\$25',
      'description': 'Quick inspection and sealing of water leakage issues in RO systems.'
    },
    {
      'name': 'RO Tank Cleaning',
      'price': '\$20',
      'description': 'Hygienic internal tank cleaning for safe and odor-free drinking water.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: mockServices.length,
        itemBuilder: (context, index) {
          final service = mockServices[index];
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
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  // Left side: Service details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          service['name']!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          service['price']!,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.green,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          service['description']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12,color: AppColors.textGrey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Right side: Arrow + Book button
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Icon(Icons.arrow_forward_ios, size: 16, color:AppColors.black),
                      // SizedBox(height: 35),
                      // SizedBox(
                      //   width: 60,
                      //   child: CustomButton(text: "Book",
                      //     height: 30,
                      //     fontSize:12 ,
                      //     borderRadius: 8,
                      //     onPressed: () {
                      //       Navigator.push(
                      //         context,
                      //         MaterialPageRoute(
                      //           builder: (_) => ServiceDetail(service: service),
                      //         ),
                      //       );
                      //     },
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
