import 'package:flutter/material.dart';
import 'package:ivy/cors/themes/app_colors.dart';
import 'package:ivy/view/widget/custom_secondary_app_bar.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ulid/ulid.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../cors/routes/routes_name.dart';
import '../../models/conversation/chat_history_response.dart';
import '../../view_models/chat_viewmodel.dart';
import '../../view_models/voting_screen_provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;



class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late String chatId;
  late stt.SpeechToText _speech;
  bool _isListening = false;
  String _recognizedText = '';
  double _confidence = 1.0;
  bool _speechAvailable = false; // Track if speech recognition is available
  bool _isInitializing = true; // Track initialization state

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _initSpeech(); // Initialize speech recognition
    WidgetsBinding.instance.addPostFrameCallback((_) {
      chatId = ModalRoute.of(context)?.settings.arguments as String? ?? Ulid().toString();
      debugPrint('Chat ID: $chatId');
      final viewModel = Provider.of<ChatViewModel>(context, listen: false);
      viewModel.fetchChatHistory(chatId);
    });
  }

  // Initialize speech recognition and check if it's available
  void _initSpeech() async {
    try {
      bool available = await _speech.initialize(
        onStatus: (val) => debugPrint('onStatus: $val'),
        onError: (val) => debugPrint('onError: $val'),
      );
      if (mounted) {
        setState(() {
          _speechAvailable = available;
          _isInitializing = false;
        });
      }
    } catch (e) {
      debugPrint('Speech initialization error: $e');
      if (mounted) {
        setState(() {
          _speechAvailable = false;
          _isInitializing = false;
        });
      }
    }
  }

  @override
  void dispose() {
    if (_isListening) {
      _speech.stop();
    }
    super.dispose();
  }

  void _listen() async {
    if (!_isListening) {
      if (!_speechAvailable) {
        // Show a message that speech recognition is not available
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Speech recognition is not available on this device'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      bool available = await _speech.initialize(
        onStatus: (val) => debugPrint('onStatus: $val'),
        onError: (val) => debugPrint('onError: $val'),
      );

      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (val) => setState(() {
            _recognizedText = val.recognizedWords;
            if (val.hasConfidenceRating && val.confidence > 0) {
              _confidence = val.confidence;
            }
            // Update the text controller with recognized speech
            final viewModel = Provider.of<ChatViewModel>(context, listen: false);
            viewModel.messageController.text = _recognizedText;

            // Stop listening when we have a final result
            if (val.finalResult) {
              _stopListening();
            }
          }),
          listenFor: Duration(seconds: 30), // Maximum listening time
          pauseFor: Duration(seconds: 3),   // Pause duration to detect end of speech
          onSoundLevelChange: (level) => debugPrint('Sound level: $level'),
        );
      }
    } else {
      _stopListening();
    }
  }

  void _stopListening() {
    if (_isListening) {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomSecondaryAppBar(scaffoldKey: scaffoldKey),
      body: Consumer<ChatViewModel>(
        builder: (context, viewModel, _) {
          return Column(
            children: [
              Expanded(
                child: viewModel.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : viewModel.errorMessage.isNotEmpty
                    ? Center(child: Text(viewModel.errorMessage))
                    : ListView.builder(
                  padding: EdgeInsets.all(16.w),
                  itemCount: viewModel.messages.length,
                  itemBuilder: (context, index) {
                    final message = viewModel.messages[index];
                    final showAvatar = index == 0 ||
                        viewModel.messages[index - 1].sender != message.sender;
                    return ChatBubble(
                      message: message,
                      showAvatar: showAvatar,
                    );
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(30.r),
                        ),
                        child: TextField(
                          controller: viewModel.messageController,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Nachricht',
                            hintStyle: TextStyle(
                              color: Colors.white,
                              fontSize: 16.sp,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20.w,
                              vertical: 14.h,
                            ),
                          ),
                          onSubmitted: (value) {
                            if (value.trim().isNotEmpty) {
                              viewModel.sendMessage(chatId, value);
                              // Reset recognized text when message is sent
                              setState(() {
                                _recognizedText = '';
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    // Speech to text button - always show but handle availability
                    _isInitializing
                        ? Container(
                      decoration: BoxDecoration(
                        color: Colors.grey,
                        shape: BoxShape.circle,
                      ),
                      padding: EdgeInsets.all(12.w),
                      child: Icon(
                        Icons.mic_none,
                        color: Colors.white,
                        size: 28.w,
                      ),
                    )
                        : GestureDetector(
                      onTap: _listen,
                      child: Container(
                        decoration: BoxDecoration(
                          color: _isListening
                              ? Colors.red
                              : _speechAvailable
                              ? AppColors.primary
                              : Colors.grey,
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(12.w),
                        child: Icon(
                          _isListening ? Icons.mic : Icons.mic_none,
                          color: Colors.white,
                          size: 28.w,
                        ),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    GestureDetector(
                      onTap: () {
                        if (viewModel.messageController.text.trim().isNotEmpty) {
                          viewModel.sendMessage(chatId, viewModel.messageController.text);
                          // Reset recognized text when message is sent
                          setState(() {
                            _recognizedText = '';
                          });
                        }
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                        padding: EdgeInsets.all(12.w),
                        child: Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 28.w,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Show listening indicator and confidence
              if (_isListening)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: Row(
                    children: [
                      Icon(Icons.mic, color: Colors.red, size: 16.w),
                      SizedBox(width: 8.w),
                      Text(
                        'Listening...',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 14.sp,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      // Text(
                      //   'Confidence: ${(_confidence * 100).toStringAsFixed(1)}%',
                      //   style: TextStyle(
                      //     color: Colors.grey,
                      //     fontSize: 12.sp,
                      //   ),
                      // ),
                    ],
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}






class ChatBubble extends StatelessWidget {
  final ChatHistoryResponse message;
  final bool showAvatar;

  const ChatBubble({
    super.key,
    required this.message,
    required this.showAvatar,
  });

  @override
  Widget build(BuildContext context) {
    final isUser = message.sender == 'user';
    final bubbleColor = isUser ? AppColors.primary : Color(0xFFE4E6EB);
    final textColor = isUser ? Colors.white : Colors.black87;
    final timestampColor = isUser ? Colors.white70 : Colors.black54;
    final borderRadius = BorderRadius.only(
      topLeft: Radius.circular(isUser ? 18.r : 4.r),
      topRight: Radius.circular(isUser ? 4.r : 18.r),
      bottomLeft: Radius.circular(18.r),
      bottomRight: Radius.circular(18.r),
    );

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.h),
      child: Align(
        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: EdgeInsets.only(
            left: isUser ? 64.w : 8.w,
            right: isUser ? 8.w : 64.w,
          ),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75,
          ),
          child: Column(
            crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (!isUser && showAvatar) ...[
                    CircleAvatar(
                      radius: 16.w,
                      backgroundColor: AppColors.primary,
                      child: Icon(
                        Icons.smart_toy,
                        size: 20.w,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(width: 8.w),
                  ],
                  Flexible(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 8.h,
                            horizontal: 12.w,
                          ),
                          decoration: BoxDecoration(
                            color: bubbleColor,
                            borderRadius: borderRadius,
                          ),
                          child: Column(
                            crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                            children: [
                              Text(
                                message.messageText ?? 'No message content',
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 16.sp,
                                  fontFamily: 'Segoe UI',
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                _formatTimestamp(message.timestamp),
                                style: TextStyle(
                                  color: timestampColor,
                                  fontSize: 11.sp,
                                  fontFamily: 'Segoe UI',
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: isUser ? -8.w : null,
                          left: isUser ? null : -8.w,
                          child: CustomPaint(size: Size(12.w, 12.h)),
                        ),
                      ],
                    ),
                  ),
                  if (isUser) SizedBox(width: 8.w),
                ],
              ),
              if (!isUser && message.fullResponse != null) ...[
                SizedBox(height: 8.h),
                _buildFullResponseContent(context, message.fullResponse!),
              ],
            ],
          ),
        ),
      ),
    );
  }

  String _formatTimestamp(String? timestamp) {
    if (timestamp == null) return '';
    try {
      final dateTime = DateTime.parse(timestamp);
      return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
    } catch (e) {
      debugPrint('Timestamp parsing error: $e');
      return timestamp;
    }
  }

  void _showRestaurantDialog(BuildContext context, Restaurant restaurant, VotingScreenProvider providerVoting) {
    debugPrint('Opening dialog for restaurant: ${restaurant.name}');
    debugPrint('Opening dialog for ID: ${restaurant.id}');
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext dialogContext) {
        debugPrint('Dialog builder called');
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          contentPadding: EdgeInsets.all(16.w),
          title: Text(
            restaurant.name ?? 'Unknown Restaurant',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20.sp,
              fontFamily: 'Segoe UI',
            ),
            overflow: TextOverflow.ellipsis,
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.9,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (restaurant.images != null && restaurant.images!.isNotEmpty) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: SizedBox(
                        height: 150.h,
                        width: double.infinity,
                        child: Image.network(
                          restaurant.images!.first,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('Image load error: $error');
                            return Container(
                              height: 150.h,
                              color: Colors.grey[200],
                              child: Icon(
                                Icons.restaurant,
                                size: 50.w,
                                color: Colors.grey,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                  ],
                  if (restaurant.address != null) ...[
                    Text(
                      'Address: ${restaurant.address!.street ?? ''} ${restaurant.address!.houseNumber ?? ''}${restaurant.address!.addressLine2 != null ? ', ${restaurant.address!.addressLine2}' : ''}, ${restaurant.address!.postalCode ?? ''} ${restaurant.address!.city ?? ''}${restaurant.address!.district != null ? ', ${restaurant.address!.district}' : ''}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                    if (restaurant.address!.latitude != null && restaurant.address!.longitude != null)
                      Text(
                        'Coordinates: (${restaurant.address!.latitude}, ${restaurant.address!.longitude})',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontFamily: 'Segoe UI',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    SizedBox(height: 8.h),
                  ],
                  if (restaurant.phoneNumber != null)
                    Text(
                      'Phone: ${restaurant.phoneNumber}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (restaurant.email != null)
                    Text(
                      'Email: ${restaurant.email}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (restaurant.website != null)
                    Text(
                      'Website: ${restaurant.website}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (restaurant.menuUrl != null && restaurant.menuUrl!.isNotEmpty)
                    Text(
                      'Menu: ${restaurant.menuUrl!.join(", ")}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  SizedBox(height: 8.h),
                  if (restaurant.michelinStars != null && restaurant.michelinStars! > 0)
                    Row(
                      children: List.generate(
                        restaurant.michelinStars!,
                            (index) =>
                            Icon(Icons.star, color: Colors.amber, size: 20.w),
                      ),
                    ),
                        if (restaurant.cuisines != null && restaurant.cuisines!.isNotEmpty)
                  Text(
                    'Cuisines: ${restaurant.cuisines!.join(", ")}',
                    style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  if (restaurant.ambiences != null && restaurant.ambiences!.isNotEmpty)
                    Text(
                      'Ambiences: ${restaurant.ambiences!.join(", ")}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  if (restaurant.priceRange != null)
                    Text(
                      'Price Range: ${restaurant.priceRange}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                    ),
                  if (restaurant.suitableVegetarian != null)
                    Text(
                      'Vegetarian Friendly: ${restaurant.suitableVegetarian == 1 ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.suitableVegan != null)
                    Text(
                      'Vegan Friendly: ${restaurant.suitableVegan == 1 ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.accessibility != null)
                    Text(
                      'Accessibility: ${restaurant.accessibility! ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.parkingInfo != null)
                    Text(
                      'Parking: ${restaurant.parkingInfo! ? 'Available' : 'Not Available'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.outdoorSeating != null)
                    Text(
                      'Outdoor Seating: ${restaurant.outdoorSeating! ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.dogsAllowed != null)
                    Text(
                      'Dogs Allowed: ${restaurant.dogsAllowed! ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.kidFriendly != null)
                    Text(
                      'Kid Friendly: ${restaurant.kidFriendly! ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.noiseLevel != null)
                    Text(
                      'Noise Level: ${restaurant.noiseLevel}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.suitableBusiness != null)
                    Text(
                      'Business Suitable: ${restaurant.suitableBusiness == 1 ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.suitableDate != null)
                    Text(
                      'Date Suitable: ${restaurant.suitableDate == 1 ? 'Yes' : 'No'}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.instagramFactor != null)
                    Text(
                      'Instagram Factor: ${restaurant.instagramFactor}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                    ),
                  if (restaurant.paymentOptions != null && restaurant.paymentOptions!.isNotEmpty)
                    Text(
                      'Payment Options: ${restaurant.paymentOptions!.join(", ")}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  if (restaurant.specialFeatures != null && restaurant.specialFeatures!.isNotEmpty)
                    Text(
                      'Special Features: ${restaurant.specialFeatures!.join(", ")}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  if (restaurant.menuItems != null && restaurant.menuItems!.isNotEmpty)
                    Text(
                      'Menu Items: ${restaurant.menuItems!.join(", ")}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  SizedBox(height: 12.h),
                  if (restaurant.openingHours != null && restaurant.openingHours!.isNotEmpty) ...[
                    Text(
                      'Opening Hours:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                        fontFamily: 'Segoe UI',
                      ),
                    ),
                    ...restaurant.openingHours!.map(
                          (hours) => Text(
                        '${hours.dayOfWeek}: ${hours.openTime} - ${hours.closeTime}${hours.openTime2 != null ? ', ${hours.openTime2} - ${hours.closeTime2}' : ''}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontFamily: 'Segoe UI',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ).toList(),
                  ],
                  if (restaurant.socialMediaLinks != null && restaurant.socialMediaLinks!.isNotEmpty) ...[
                    SizedBox(height: 12.h),
                    Text(
                      'Social Media:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16.sp,
                        fontFamily: 'Segoe UI',
                      ),
                    ),
                    ...restaurant.socialMediaLinks!.map(
                          (link) => Text(
                        '${link.platform}: ${link.url}',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontFamily: 'Segoe UI',
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ).toList(),
                  ],
                  if (restaurant.description != null)
                    Text(
                      'Description: ${restaurant.description}',
                      style: TextStyle(fontSize: 14.sp, fontFamily: 'Segoe UI'),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 4,
                    ),
                ],
              ),
            ),
          ),
          actions: [
            if (restaurant.website != null)
              OutlinedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:  Colors.transparent,
                ),
                onPressed: () {
                  debugPrint('Opening website entry for restaurant: ${restaurant.id}');
                  providerVoting.setEntityIds([restaurant.id!]);
                  Navigator.pushNamed(context, RouteName.timeSlotScreen);
                },
                child: Text(
                  'Vote',
                  style: TextStyle(
                    color: const Color(0xFF000000),
                    fontSize: 14.sp,
                    fontFamily: 'Segoe UI',
                  ),
                ),
              ),
            if (restaurant.bookingLink != null)
              TextButton(
                onPressed: () async {
                  debugPrint('Booking link clicked: ${restaurant.bookingLink}');
                  final bookingUrl = Uri.parse(restaurant.bookingLink.toString());
                  if (await canLaunchUrl(bookingUrl)) {
                    await launchUrl(bookingUrl);
                  } else {
                    debugPrint('Could not launch $bookingUrl');
                  }
                },
                child: Text(
                  'Book Now',
                  style: TextStyle(
                    color: const Color(0xFF0084FF),
                    fontSize: 14.sp,
                    fontFamily: 'Segoe UI',
                  ),
                ),
              ),

          ],
        );
      },
    ).then((_) {
      debugPrint('Dialog closed');
    });
  }
  Widget _buildFullResponseContent(
      BuildContext context,
      FullResponse fullResponse,
      ) {
    final providerVoting = Provider.of<VotingScreenProvider>(
      context,
      listen: false,
    );
    final restaurants = fullResponse.restaurants;
    final reply = fullResponse.reply;
    final latestSearch = fullResponse.latestSearchDTO;
    List<Widget> contentWidgets = [];

    if (reply != null && reply.isNotEmpty) {
      contentWidgets.add(
        Container(
          padding: EdgeInsets.all(12.w),
          margin: EdgeInsets.only(bottom: 16.h),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F6F5),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            reply,
            style: TextStyle(
              fontSize: 16.sp,
              color: Colors.black87,
              fontFamily: 'Segoe UI',
            ),
          ),
        ),
      );
    }

    if (restaurants != null && restaurants.isNotEmpty) {
      contentWidgets.addAll(
        restaurants.map((restaurant) {
          return InkWell(
            onTap: () {
              debugPrint('Restaurant card tapped: ${restaurant.name}');
              _showRestaurantDialog(context, restaurant, providerVoting);
            },
            borderRadius: BorderRadius.circular(12.r),
            child: Card(
              margin: EdgeInsets.only(bottom: 16.h),
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (restaurant.images != null && restaurant.images!.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(12.r),
                      ),
                      child: SizedBox(
                        height: 180.h,
                        width: double.infinity,
                        child: Image.network(
                          restaurant.images!.first,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            debugPrint('Image load error: $error');
                            return Container(
                              height: 180.h,
                              color: Colors.grey[200],
                              child: Icon(
                                Icons.restaurant,
                                size: 50.w,
                                color: Colors.grey,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text(
                                restaurant.name ?? 'Unknown Restaurant',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20.sp,
                                  color: Colors.black87,
                                  fontFamily: 'Segoe UI',
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (restaurant.michelinStars != null && restaurant.michelinStars! > 0) ...[
                              SizedBox(width: 8.w),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: List.generate(
                                  restaurant.michelinStars!,
                                      (index) => Icon(
                                    Icons.star,
                                    color: Colors.amber,
                                    size: 20.w,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        SizedBox(height: 8.h),
                        if (restaurant.address != null)
                          Text(
                            '${restaurant.address!.street ?? ''} ${restaurant.address!.houseNumber ?? ''}, ${restaurant.address!.city ?? ''}',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.black54,
                              fontFamily: 'Segoe UI',
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        SizedBox(height: 8.h),
                        if (restaurant.cuisines != null && restaurant.cuisines!.isNotEmpty)
                          Text(
                            'Cuisine: ${restaurant.cuisines!.join(", ")}',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.black54,
                              fontFamily: 'Segoe UI',
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 2,
                          ),
                        SizedBox(height: 8.h),
                        if (restaurant.priceRange != null)
                          Text(
                            'Price Range: ${restaurant.priceRange}',
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Colors.black54,
                              fontFamily: 'Segoe UI',
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        SizedBox(height: 12.h),
                        if (restaurant.description != null)
                          Text(
                            restaurant.description!,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.black54,
                              fontFamily: 'Segoe UI',
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 4,
                          ),
                        SizedBox(height: 12.h),
                        if (restaurant.website != null || restaurant.bookingLink != null)
                          Row(
                            children: [
                              if (restaurant.website != null)
                                TextButton(
                                  onPressed: () async {
                                    debugPrint('Website clicked: ${restaurant.website}');
                                    final url = Uri.parse(restaurant.website!);
                                    if (await canLaunchUrl(url)) {
                                      await launchUrl(url);
                                    } else {
                                      debugPrint('Could not launch $url');
                                    }
                                  },
                                  child: Text(
                                    'Visit Website',
                                    style: TextStyle(
                                      color: const Color(0xFF0084FF),
                                      fontSize: 14.sp,
                                      fontFamily: 'Segoe UI',
                                    ),
                                  ),
                                ),
                              if (restaurant.bookingLink != null)
                                TextButton(
                                  onPressed: () async {
                                    debugPrint('Booking link clicked: ${restaurant.bookingLink}');
                                    final url = Uri.parse(restaurant.bookingLink!);
                                    if (await canLaunchUrl(url)) {
                                      await launchUrl(url);
                                    } else {
                                      debugPrint('Could not launch $url');
                                    }
                                  },
                                  child: Text(
                                    'Book Now',
                                    style: TextStyle(
                                      color: const Color(0xFF0084FF),
                                      fontSize: 14.sp,
                                      fontFamily: 'Segoe UI',
                                    ),
                                  ),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      );
    }

    if (latestSearch != null && latestSearch.restaurantSearchDTO != null) {
      contentWidgets.add(
        Card(
          margin: EdgeInsets.only(bottom: 16.h),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Search Details',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18.sp,
                    color: Colors.black87,
                    fontFamily: 'Segoe UI',
                  ),
                ),
                if (latestSearch.restaurantSearchDTO!.district != null)
                  Text(
                    'District: ${latestSearch.restaurantSearchDTO!.district}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.black54,
                      fontFamily: 'Segoe UI',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                if (latestSearch.restaurantSearchDTO!.priceRange != null)
                  Text(
                    'Price Range: ${latestSearch.restaurantSearchDTO!.priceRange}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.black54,
                      fontFamily: 'Segoe UI',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                if (latestSearch.restaurantSearchDTO!.cuisineTags != null &&
                    latestSearch.restaurantSearchDTO!.cuisineTags!.isNotEmpty)
                  Text(
                    'Cuisines: ${latestSearch.restaurantSearchDTO!.cuisineTags!.join(", ")}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.black54,
                      fontFamily: 'Segoe UI',
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
              ],
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: contentWidgets,
    );
  }
}

