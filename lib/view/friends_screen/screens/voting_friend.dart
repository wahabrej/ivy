import 'package:flutter/material.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:provider/provider.dart';

import '../../../cors/constants/api_endpoints.dart';
import '../../../view_models/friend_connection_provider.dart';
import '../../../view_models/voting_screen_provider.dart';
import '../../widget/custom_drawer.dart';

class VotingFriendScreen extends StatefulWidget {
  const VotingFriendScreen({super.key});

  @override
  State<VotingFriendScreen> createState() => _VotingFriendScreenState();
}

class _VotingFriendScreenState extends State<VotingFriendScreen> {
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController titleController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<FriendConnectionProvider>(
        context,
        listen: false,
      ).getFriendConnection();
    });
  }

  @override
  Widget build(BuildContext context) {
    final votingProvider = Provider.of<VotingScreenProvider>(
      context,
      listen: false,
    );

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xffF9F9F9),
      appBar: CustomAppBar(scaffoldKey: scaffoldKey),
      drawer: const CustomDrawer(),
      body: Consumer<FriendConnectionProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.errorMessage != null) {
            return Center(child: Text(provider.errorMessage!));
          } else if (provider.friendConnections.isEmpty) {
            return const Center(child: Text('No connections  found'));
          }

          return ListView.builder(
            itemCount: provider.friendConnections.length,
            itemBuilder: (context, index) {
              final friendModel = provider.friendConnections[index];
              final friend = friendModel.friend;

              final name =
                  friend != null
                      ? '${friend.firstname ?? ''} ${friend.lastname ?? ''}'
                          .trim()
                      : 'Unknown';
              final imageUrl =
                  friend?.profilePictureUrl ??
                  'https://via.placeholder.com/150';
              final email = friend?.email ?? 'No email';
              final dateOfBirth = friend?.dateOfBirth ?? 'N/A';
              final friendId = friend?.id?.toString() ?? '';
              return UserCard(
                imageUrl: imageUrl,
                name: name,
                email: email,
                dateOfBirth: dateOfBirth,
                friendId: friendId,
                showBellIcon: friendModel.status == 'PENDING',
                onTap: () {
                  // Show dialog when tapping user
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        content: TextField(
                          controller: titleController,
                          decoration: const InputDecoration(
                            labelText: 'Reason',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        actions: [
                          Align(
                            alignment: Alignment.center,
                            child: ElevatedButton(

                              style: TextButton.styleFrom(
                                backgroundColor: Color(0xff21603E),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text('Starten'),
                              onPressed: () {
                                votingProvider.setTitle(titleController.text);
                                votingProvider.setFriendIds([
                                  int.parse(friendId),
                                ]);
                                votingProvider.submitVote();
                                debugPrint(
                                  "Saved Title: ${titleController.text}, FriendId: $friendId",
                                );
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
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
  final String friendId;
  final bool showBellIcon;
  final VoidCallback onTap;

  const UserCard({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.email,
    required this.dateOfBirth,
    required this.friendId,
    required this.showBellIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    debugPrint('Friend imageUrl: ${ApiEndpoints.baseUrl}$imageUrl');
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          radius: 25,
          backgroundImage: NetworkImage("${ApiEndpoints.baseUrl}$imageUrl"),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w500)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              email,
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            Text(
              'DOB: $dateOfBirth',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
        trailing:
            showBellIcon
                ? const Icon(Icons.notifications, color: AppColors.textColor)
                : null,
        onTap: onTap,
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const CustomAppBar({super.key, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xffF9F3EB),
      leading: IconButton(
        icon: const Icon(Icons.menu, color: Colors.black),
        onPressed: () => scaffoldKey.currentState?.openDrawer(),
      ),
      title: const Text('Friends', style: TextStyle(color: Colors.black)),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
