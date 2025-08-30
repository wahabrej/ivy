import 'package:flutter/material.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:provider/provider.dart';
import '../../cors/constants/api_endpoints.dart';
import '../../view_models/parent_screen.dart';
import '../../view_models/profile_screen_provider.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileScreenProvider>(context);
    debugPrint(
      "drawer image url : ${ApiEndpoints.baseUrl}${profileProvider?.profile!.profilePictureUrl}",
    );

    return Drawer(
      backgroundColor: Color(0xffF9F3EB),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(height: 40),
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: Transform.translate(
                      offset: Offset(27, 0),
                      child: Image.asset('assets/images/app_bar_logo.jpeg', scale: 3),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () {
                      Navigator.pop(context); // Close the drawer
                    },
                  ),
                ],
              ),

              SizedBox(height: 10),
              CircleAvatar(
                radius: 30,
                backgroundImage:
                    profileProvider.profile?.profilePictureUrl != null
                        ?  NetworkImage(
                          "${ApiEndpoints.baseUrl}${profileProvider.profile!.profilePictureUrl}",
                        )
                        : const NetworkImage(
                          "https://img.freepik.com/premium-vector/default-avatar-profile-icon-social-media-user-image-gray-avatar-icon-blank-profile-silhouette-vector-illustration_561158-3383.jpg?w=360",
                        ),
              ),

              SizedBox(height: 10),
              Text(
                "${profileProvider.profile!.firstName}",
                style: TextStyle(
                  color: Color(0xFF000000),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          ListTile(
            title: const Text('Mein Account', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),),
            onTap: () async {
              await context
                  .read<ParentScreenProvider>()
                  .onSelectedIndex(3);
            },
          ),
          ListTile(
            title: Text('Favoriten', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),),
            onTap: () {
              Navigator.pushNamed(context, RouteName.favoritesScreen);
            },
          ),
          ListTile(
            title: Text('Top Empfehlungen Meiner Freunde', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),),
            onTap: () {
              Navigator.pushNamed(context, RouteName.friendTopReviewScreen);            },
          ),
          ListTile(
            title: Text('Letzte Bewertungen', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),),
            onTap: () {
              Navigator.pushNamed(context, RouteName.reviewScreen);
            },
          ),
          ListTile(
            title: Text('Chat Historie', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),),
            onTap: () {
              Navigator.pushNamed(context, RouteName.chatHistory);
            },
          ),
          ListTile(
            title: Text('Abstimmungen', style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),),
            onTap: () {
              Navigator.pushNamed(context, RouteName.votingOverview);
            },
          ),
        ],
      ),
    );
  }
}
