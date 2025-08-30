import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomSecondaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const CustomSecondaryAppBar({super.key, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 3,
      backgroundColor: Color(0xFFF9F3EB),
      shadowColor: Color(0xFFF9F3EB),
      surfaceTintColor: Color(0xFFF9F3EB),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 28),
        onPressed: () => Navigator.pop(context),
      ),
      title: Image.asset('assets/images/app_bar_logo.jpeg', scale: 2.5),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(50.h);
}
