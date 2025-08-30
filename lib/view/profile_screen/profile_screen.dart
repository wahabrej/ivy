import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:ivy/view_models/parent_screen.dart';
import 'package:provider/provider.dart';

import '../../cors/routes/routes_name.dart';
import '../../cors/services/token_storage.dart';
import '../../view_models/profile_screen_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch profile data when screen loads
    Future.microtask(
      () =>
          Provider.of<ProfileScreenProvider>(
            context,
            listen: false,
          ).getProfileData(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileScreenProvider>();
    final tokenStorage = TokenStorage();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F4ED),
      appBar: AppBar(
        surfaceTintColor: Color(0xFFF8F4ED),
        shadowColor: Color(0xFFF8F4ED),
        backgroundColor: const Color(0xFFF8F4ED),
        leading: GestureDetector(
          onTap: () {
            context.read<ParentScreenProvider>().onSelectedIndex(0);
          },
          child: Icon(Icons.arrow_back_ios_new, color: Colors.black),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child:
                profileProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : profileProvider.errorMessage != null
                    ? Center(
                      child: Text(
                        profileProvider.errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    )
                    : Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/app_bar_logo.jpeg'),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Dein Profil',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {},

                              /// todo edit preferences
                              child: Icon(
                                Icons.edit,
                                size: 20,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 30),
                        CircleAvatar(
                          radius: 60,
                          backgroundImage:
                              profileProvider.profile?.profilePictureUrl != null
                                  ? NetworkImage(
                                    '${ApiEndpoints.baseUrl}${profileProvider.profile?.profilePictureUrl}',
                                  )
                                  : NetworkImage(
                                    'https://img.freepik.com/premium-vector/default-avatar-profile-icon-social-media-user-image-gray-avatar-icon-blank-profile-silhouette-vector-illustration_561158-3383.jpg?w=360',
                                  ),
                          backgroundColor: Colors.grey[200],
                        ),
                        const SizedBox(height: 30),
                        const Icon(
                          Icons.qr_code_rounded,
                          size: 60,
                          color: Colors.black87,
                        ),
                        const SizedBox(height: 30),
                        _buildDetailText(
                          profileProvider.profile?.firstName ?? '',
                          isBold: true,
                        ),
                        _buildDetailText(
                          profileProvider.profile?.lastName ?? '',
                          isBold: true,
                        ),
                        _buildDetailText(
                          profileProvider.profile?.dateOfBirth ?? '',
                        ),
                        _buildDetailText(profileProvider.profile?.email ?? ''),
                        const SizedBox(height: 40),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, RouteName.favoritesScreen);
                          },

                          /// todo navigate to favorites event or restaurant screen
                          child: _buildDetailText('Favoriten'),
                        ),
                        _buildDetailText('Einstellungen'),
                        const SizedBox(height: 10),
                        GestureDetector(
                          onTap: () async {
                            await context
                                .read<ParentScreenProvider>()
                                .onSelectedIndex(0);
                            await tokenStorage.clearToken();
                            if (context.mounted) {
                              Navigator.pushNamed(
                                context,
                                RouteName.loginScreen,
                              );
                            }
                          },
                          child: Text(
                            "Log Out",
                            style: TextStyle(
                              fontSize: 20.sp,
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailText(String text, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 18,
          fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          color: Colors.black87,
        ),
      ),
    );
  }
}
