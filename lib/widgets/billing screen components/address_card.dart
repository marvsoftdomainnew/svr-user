import 'package:flutter/material.dart';
import 'package:svr/Constants/app_colors.dart';

class AddressCard extends StatelessWidget {
  final String? address;
  const AddressCard({super.key, required this.address});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.location_on, color: Colors.redAccent),
        title: const Text("Deliver to"),
        subtitle: Text(address ?? "Loading address..."),
      ),
    );
  }
}
