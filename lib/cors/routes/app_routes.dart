import 'package:flutter/cupertino.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/view/auth/verification_screen.dart';
import 'package:ivy/view/friend_profile/friend_profile.dart';

import 'package:ivy/view/parent_screen/parent_screen.dart';
import 'package:ivy/view/reels/reels_screen.dart';
import 'package:ivy/view/voting_screen/voting_screen.dart';

import 'package:ivy/view/login/login_screen.dart';
import 'package:ivy/view/restaurent_details/restaurant_detail_screen.dart';
import 'package:ivy/view/review_screen/reviews_screen.dart';
import 'package:ivy/view/splash_screen/splash_screen.dart';
import 'package:ivy/view_models/parent_screen.dart';
import '../../view/auth/city_country_side/city_country_screen.dart';
import '../../view/auth/create_account/create_account_screen.dart';
import '../../view/auth/fast_slow_food_screen/first_or_slow_food_screen.dart';
import '../../view/auth/interesting_screen/interesting_screen.dart';
import '../../view/auth/modern_rustical/modern_or_rustical_screen.dart';
import '../../view/auth/party_or_date/party_or_date_screen.dart';
import '../../view/auth/register/register.dart';

import '../../view/conversation/chat_history.dart';

import '../../view/conversation/chat_screen.dart';
import '../../view/conversation/time_slote_screen.dart';
import '../../view/favourite/favorites_screen.dart';
import '../../view/friends_screen/screens/friends_screen.dart';
import '../../view/friends_screen/screens/voting_friend.dart';
import '../../view/home/home_screen.dart';
import '../../view/home/mood_board_detail_screen.dart';
import '../../view/parent_screen/parent_screen.dart';

import '../../view/profile_screen/profile_screen.dart';
import '../../view/reels/reels_screen.dart';

import '../../view/review_screen/review_Detail_screen.dart';
import '../../view/top_review/friend_top_review_screen.dart';
import '../../view/top_review/resturent_detail_screen.dart';
import '../../view/voting_resturent/voting_resturent_screen.dart';
import '../../view/voting_screen/voting_detail_screen.dart';
import '../../view/voting_screen/voting_overview.dart';
import '../../view/voting_screen/voting_screen.dart';

class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    //'/': (context) => InterestingScreen(),
    '/': (context) => SplashScreen(),

    RouteName.homeScreen: (context) => const HomeScreen(),
    RouteName.friendProfile: (context) => FriendProfileScreen(),
    RouteName.createAccountScreen: (context) => CreateAccountScreen(),
    RouteName.cityCountryScreen: (context) => CityCountryScreen(),
    RouteName.partyOrDateScreen: (context) => PartyOrDateScreen(),
    RouteName.modernOrRusticalScreen: (context) => ModernOrRusticalScreen(),
    RouteName.firstOrSlowFoodScreen: (context) => FirstOrSlowFoodScreen(),
    RouteName.interestingScreen: (context) => InterestingScreen(),
    RouteName.reviewScreen: (context) => const ReviewsScreen(),
    RouteName.loginScreen: (context) => const LoginScreen(),
    RouteName.chatScreen: (context) => const ChatScreen(),
    RouteName.restaurantDetailScreen:
        (context) => const RestaurantDetailScreen(),
    RouteName.votingScreen: (context) => VotingScreen(),
    RouteName.reelsScreen: (context) => ReelsScreen(),
    RouteName.votingRestaurantScreen:
        (context) => const VotingRestaurantScreen(),

    RouteName.parentScreen: (context) => const ParentScreen(),
    RouteName.register: (context) => const Register(),
    RouteName.favoritesScreen: (context) => const FavoritesScreen(),
    RouteName.chatHistory: (context) => const ChatHistory(),
    RouteName.votingOverview: (context) => const VotingOverview(),
    RouteName.profileScreen: (context) => const ProfileScreen(),
    RouteName.moodBoardDetailScreen: (context) => const MoodBoardDetailScreen(),
    RouteName.friendTopReviewScreen: (context) => const FriendTopReviewScreen(),
    RouteName.timeSlotScreen: (context) => const TimeSlotScreen(),
    RouteName.friendsScreen: (context) => const FriendsScreen(),
    RouteName.votingFriendScreen: (context) => const VotingFriendScreen(),
    RouteName.verificationEmailScreen: (context) => const VerificationScreen(),
    RouteName.topReviewResturentDetailScreen:
        (context) =>  TopReviewResturentDetailScreen(),
    RouteName.reviewDetailScreen:
        (context) =>  ReviewDetailScreen(),
    RouteName.votingDetailScreen:
        (context) =>  VotingDetailScreen(),
  };
}
