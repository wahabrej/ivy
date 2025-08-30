import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/view/widget/custom_secondary_app_bar.dart';
import 'package:provider/provider.dart';
import '../../view_models/chat_history_viewmodel.dart';
import '../../view_models/chat_viewmodel.dart';

class ChatHistory extends StatefulWidget {
  const ChatHistory({super.key});

  @override
  State<ChatHistory> createState() => _ChatHistoryState();
}

class _ChatHistoryState extends State<ChatHistory> {

  String formatDate(String dateTimeString) {
    DateTime dateTime = DateTime.parse(dateTimeString);
    return DateFormat('hh:mm a dd-MM-yy').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    return ChangeNotifierProvider(
      create: (context) => ChatHistoryViewModel(),
      child: Consumer<ChatHistoryViewModel>(
        builder: (context, viewModel, child) {
          return Scaffold(
            appBar: CustomSecondaryAppBar(scaffoldKey: scaffoldKey),
            backgroundColor: Colors.white,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    const Center(
                      child: Text(
                        'Chat Historie',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    viewModel.isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : viewModel.errorMessage.isNotEmpty
                        ? Center(child: Text(viewModel.errorMessage))
                        : Expanded(
                      child: ListView.builder(
                        itemCount: viewModel.chatSessions.length,
                        itemBuilder: (context, index) {
                          final chatSession = viewModel.chatSessions[index];
                          return _buildHistoryTile(
                            title: chatSession.chatName ?? 'No name',
                            subtitle: "Created at: ${formatDate(chatSession.createdAt!)}",
                            onTap: () {
                              Provider.of<ChatViewModel>(context, listen: false).clearMessages();

                              final chatId = chatSession.chatId ?? '';
                            //  viewModel.selectChat(chatId);

                              Navigator.pushNamed(
                                context,
                                RouteName.chatScreen,
                                arguments: chatId,
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHistoryTile({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      height: 100.h,
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 14.sp)),
        onTap: onTap,  // Pass the onTap callback to handle tap action
      ),
    );
  }
}
