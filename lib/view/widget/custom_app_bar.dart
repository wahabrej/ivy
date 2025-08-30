import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;

  const CustomAppBar({super.key, required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 3,
      backgroundColor: Color(0xFFF9F3EB),
      shadowColor: Color(0xFFF9F3EB),
      surfaceTintColor: Color(0xFFF9F3EB),
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded, color: Colors.black, size: 36),
        onPressed: () => scaffoldKey.currentState?.openDrawer(),
      ),
      title: Image.asset('assets/images/app_bar_logo.jpeg', scale: 2.5),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(50.h);
}
