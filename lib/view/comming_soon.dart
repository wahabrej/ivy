import 'package:flutter/material.dart';
import 'package:ivy/view/widget/custom_drawer.dart';
import 'friends_screen/screens/friends_screen.dart';
import 'friends_screen/screens/voting_friend.dart';
class ComingSon extends StatelessWidget {
  const ComingSon({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: const Color(0xffF9F9F9),
      appBar: CustomAppBar(scaffoldKey: scaffoldKey),
      drawer: const CustomDrawer(),
      body: Center(
        child: Text(
          'Coming Soon',
          style: TextStyle(
            fontSize: 14,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
