import 'package:ivy/models/feed_story_reel_model.dart';
import 'package:ivy/view_models/chat_history_viewmodel.dart';
import 'package:ivy/view_models/chat_viewmodel.dart';
import 'package:ivy/view_models/feed_story_provider.dart';
import 'package:ivy/view_models/interest_viewmodel.dart';
import 'package:ivy/view_models/restaurant_details_provider.dart';
import 'package:ivy/view_models/voting_all_provider.dart';
import 'package:ivy/view_models/voting_screen_provider.dart';
import 'package:provider/provider.dart';
import '../../view/home/widgets/review_card_widget.dart';
import '../../view_models/auth_screen_provider.dart';
import '../../view_models/favorite_resturent_provider.dart';
import '../../view_models/friend_connection_provider.dart';
import '../../view_models/friend_profile_detail_provider.dart';
import '../../view_models/friend_review_top_provider.dart';
import '../../view_models/home_screen_provider.dart';
import '../../view_models/mood_board_screen_provider.dart';
import '../../view_models/parent_screen.dart';
import '../../view_models/preferences_provider.dart';
import '../../view_models/profile_screen_provider.dart';
import '../../view_models/review_user_provider.dart' hide MoodBoardScreenProvider;

class AppProviders {
  static List<ChangeNotifierProvider> getProviders() {
    return [
      ChangeNotifierProvider<ParentScreenProvider>(
        create: (context) => ParentScreenProvider(),
      ),
      ChangeNotifierProvider<AuthScreenProvider>(
        create: (context) => AuthScreenProvider(),
      ),
      ChangeNotifierProvider<HomeScreenProvider>(
        create: (context) => HomeScreenProvider(),
      ),
      ChangeNotifierProvider<FavoriteRestaurantProvider>(
        create: (context) => FavoriteRestaurantProvider(),
      ),
      ChangeNotifierProvider<ReviewUserProvider>(
        create: (context) => ReviewUserProvider(),
      ),
      ChangeNotifierProvider<FriendConnectionProvider>(
        create: (context) => FriendConnectionProvider(),
      ),
      ChangeNotifierProvider<VotingAllProvider>(
        create: (context) => VotingAllProvider(),
      ),
      ChangeNotifierProvider<MoodBoardScreenProvider>(
        create: (context) => MoodBoardScreenProvider(),
      ),

      ChangeNotifierProvider<InterestViewModel>(
        create: (context) => InterestViewModel(),
      ),
      ChangeNotifierProvider<ProfileScreenProvider>(
        create: (context) => ProfileScreenProvider(),
      ),
      ChangeNotifierProvider<PreferencesProvider>(
        create: (context) => PreferencesProvider(),
      ),
      ChangeNotifierProvider<ChatViewModel>(
        create: (context) => ChatViewModel(),
      ),
      ChangeNotifierProvider<ChatHistoryViewModel>(
        create: (context) => ChatHistoryViewModel(),
      ),

      ChangeNotifierProvider<FriendProfileDetailProvider>(
        create: (context) => FriendProfileDetailProvider(),
      ),


      ChangeNotifierProvider<FriendReviewTopProvider>(
        create: (context) => FriendReviewTopProvider(),
      ),
      ChangeNotifierProvider<FeedStoryProvider>(
        create: (context) => FeedStoryProvider(),
      ),
      ChangeNotifierProvider<VotingScreenProvider>(
        create: (context) => VotingScreenProvider(),
      ),
      ChangeNotifierProvider<RestaurantDetailsProvider>(
        create: (context) => RestaurantDetailsProvider(),
      ),
    ];
  }
}
