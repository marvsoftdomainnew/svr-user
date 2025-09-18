import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr/services/sharedpreferences_service.dart';
import 'package:svr/viewmodels/user_profile_controller.dart';
import 'package:svr/views/profile/edit_profile_screen.dart';
import '../../Constants/app_colors.dart';
import '../../Constants/app_keys.dart';

class ProfileScreen extends StatefulWidget {
  final File? profileImage;
  const ProfileScreen({super.key, this.profileImage});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late SharedPreferencesService prefsService;

  @override
  void initState() {
    super.initState();
    _markProfileCompleted();
    Future.delayed(Duration.zero, () {
      Provider.of<ProfileProvider>(context, listen: false).fetchProfile();
    });
  }

  Future<void> _markProfileCompleted() async {
    prefsService = await SharedPreferencesService.getInstance();
    await prefsService.setBool(AppKeys.isProfileComplete, true);
  }

  void _showLogoutDialog(BuildContext context, ProfileProvider provider) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                provider.logout(context);
              },
              child: const Text('Logout', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (provider.errorMessage.isNotEmpty) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(
                "My Profile",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              backgroundColor: AppColors.lightPrimary,
              foregroundColor: AppColors.black,
              elevation: 0,
            ),
            body: Center(child: Text(provider.errorMessage)),
          );
        }

        final profile = provider.profile;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              "My Profile",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            backgroundColor: AppColors.lightPrimary,
            foregroundColor: AppColors.black,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 12),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.logout, color: AppColors.black),
                  onPressed: () => _showLogoutDialog(context, provider),
                ),
              ),
            ],
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Header Card (avatar + edit button)
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.05),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.3),
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Stack(
                      clipBehavior:
                          Clip.none, // allow button to overflow if needed
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 35,
                              backgroundColor: AppColors.primary,
                              backgroundImage:
                                  widget.profileImage != null
                                      ? FileImage(widget.profileImage!)
                                      : null,
                              child:
                                  widget.profileImage == null
                                      ? Text(
                                        (profile?.name?.isNotEmpty ?? false)
                                            ? profile!.name!.characters.first
                                                .toUpperCase()
                                            : '?',
                                        style: const TextStyle(
                                          fontSize: 28,
                                          color: Colors.white,
                                        ),
                                      )
                                      : null,
                            ),
                            const SizedBox(width: 20),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  (profile?.name != null &&
                                          profile!.name!.length > 15)
                                      ? "${profile!.name!.substring(0, 15)}..."
                                      : profile?.name ?? "N/A",
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 4),
                                Text(
                                  profile?.email ?? "N/A",
                                  style: const TextStyle(color: Colors.grey),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Positioned Edit Button
                        Positioned(
                          top: -10,
                          right: -5,
                          child: ElevatedButton(
                            onPressed: () async {
                              final result = await Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => EditProfileScreen(),
                                ),
                              );
                              if (result == true) {
                                Provider.of<ProfileProvider>(
                                  context,
                                  listen: false,
                                ).fetchProfile();
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              minimumSize: const Size(35, 30),

                              elevation: 2,
                            ),
                            child: const Text(
                              "Edit",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Info tiles
                  _buildInfoTile(
                    "Mobile",
                    profile?.mobile ?? "N/A",
                    icon: Icons.phone,
                  ),
                  _buildInfoTile(
                    "City",
                    profile?.city ?? "N/A",
                    icon: Icons.location_city,
                  ),
                  _buildInfoTile(
                    "Building",
                    profile?.buildingName ?? "N/A",
                    icon: Icons.home_work,
                  ),
                  _buildInfoTile(
                    "Landmark",
                    profile?.landmark ?? "N/A",
                    icon: Icons.place,
                  ),
                  _buildInfoTile(
                    "Pincode",
                    profile?.pincode ?? "N/A",
                    icon: Icons.local_post_office,
                  ),
                  _buildInfoTile(
                    "Address",
                    profile?.address ?? "N/A",
                    icon: Icons.location_on,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoTile(String label, String value, {IconData? icon}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.04),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon ?? Icons.info, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
