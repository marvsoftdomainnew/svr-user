import 'dart:io';
import 'package:flutter/material.dart';
import '../../assets/app_colors.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  final String name = "John Doe";
  final String email = "johndoe@example.com";
  final String city = "New York";
  final String building = "Sunrise Tower";
  final String landmark = "Near Central Park";
  final String pincode = "10001";
  final String address = "123, Main Street, Manhattan";
  final File? profileImage;

  const ProfileScreen({super.key, this.profileImage});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(color: AppColors.black),
        ),
        elevation: 1,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            Center(
                              child: CircleAvatar(
                                radius: 60,
                                backgroundColor: Colors.grey.shade200,
                                backgroundImage: profileImage != null ? FileImage(profileImage!) : null,
                                child: profileImage == null
                                    ? Icon(Icons.person, size: 60, color: Colors.grey.shade700)
                                    : null,
                              ),
                            ),
                            Positioned(
                              top: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(builder: (_) => EditProfileScreen()),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.lighterPrimary,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    children: const [
                                      Icon(Icons.edit, size: 18, color: AppColors.darkprimary),
                                      SizedBox(width: 4),
                                      Text(
                                        "Edit",
                                        style: TextStyle(color:  AppColors.darkprimary, fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        _buildInfoTile("Name", name),
                        _buildInfoTile("Email", email),
                        _buildInfoTile("City", city),
                        _buildInfoTile("Building", building),
                        _buildInfoTile("Landmark", landmark),
                        _buildInfoTile("Pincode", pincode),
                        _buildInfoTile("Address", address),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoTile(String title, String value) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.lightestPrimary,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.lighterPrimary),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.black54,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
