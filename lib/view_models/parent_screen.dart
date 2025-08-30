import 'package:flutter/cupertino.dart';
import 'package:ivy/view/friend_profile/friend_profile.dart';
import 'package:ivy/view/friends_screen/screens/friends_screen.dart';
import 'package:ivy/view/home/home_screen.dart';
import 'package:ivy/view/profile_screen/profile_screen.dart';

import '../view/comming_soon.dart';

class ParentScreenProvider extends ChangeNotifier {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    HomeScreen(),
    FriendsScreen(),
    ComingSon(),
    ProfileScreen(),

  ];

  int get selectedIndex => _selectedIndex;
  List<Widget> get screens => _screens;

  Future<void> onSelectedIndex(int index) async {
    _selectedIndex = index;
    notifyListeners();
  }
}
