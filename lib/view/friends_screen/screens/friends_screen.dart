import 'package:flutter/material.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:provider/provider.dart';

import '../../../cors/constants/api_endpoints.dart';
import '../../../view_models/friend_connection_provider.dart';

import '../../widget/custom_app_bar.dart';
import '../../widget/custom_drawer.dart';
class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FriendConnectionProvider>(context, listen: false)
          .getFriendConnection();
    });
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xffF9F9F9),
      appBar: CustomAppBar(scaffoldKey: scaffoldKey),
      drawer: const CustomDrawer(),
      body: Consumer<FriendConnectionProvider>(
        builder: (context, provider, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Your Connections',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor,
                  ),
                ),
              ),
              Expanded(
                child: provider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : provider.errorMessage != null
                    ? Center(child: Text(provider.errorMessage!))
                    : provider.friendConnections.isEmpty
                    ? const Center(child: Text('No connections found'))
                    : ListView.builder(
                  itemCount: provider.friendConnections.length,
                  itemBuilder: (context, index) {
                    final friendModel = provider.friendConnections[index];
                    final friend = friendModel.friend;
                    final name = friend != null
                        ? '${friend.firstname ?? ''} ${friend.lastname ?? ''}'.trim()
                        : 'Unknown';
                    final imageUrl = friend?.profilePictureUrl ??
                        'https://via.placeholder.com/150';
                    final email = friend?.email ?? 'No email';
                    final dateOfBirth = friend?.dateOfBirth ?? 'N/A';

                    return UserCard(
                      imageUrl: imageUrl,
                      name: name,
                      email: email,
                      dateOfBirth: dateOfBirth,
                      showBellIcon: friendModel.status == 'PENDING',
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteName.friendProfile,
                          arguments: {
                            'friendId': friend?.id,
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class UserCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String email;
  final String dateOfBirth;
  final bool showBellIcon;
  final VoidCallback onTap;

  const UserCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.email,
    required this.dateOfBirth,
    required this.showBellIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('the friend imageUrl: ${ApiEndpoints.baseUrl}$imageUrl');
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage("${ApiEndpoints.baseUrl}$imageUrl"),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              email,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            Text(
              'DOB: $dateOfBirth',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
        trailing: showBellIcon
            ? const Icon(Icons.notifications, color: AppColors.textColor)
            : null,
        onTap: onTap,
      ),
    );
  }
}