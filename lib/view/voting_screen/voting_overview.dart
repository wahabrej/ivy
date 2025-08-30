import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/view/widget/custom_secondary_app_bar.dart';
import 'package:provider/provider.dart';

import '../../view_models/voting_all_provider.dart';

class VotingOverview extends StatefulWidget {
  const VotingOverview({super.key});

  @override
  State<VotingOverview> createState() => _VotingOverviewState();
}

class _VotingOverviewState extends State<VotingOverview> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Only fetch the voting list initially
      Provider.of<VotingAllProvider>(context, listen: false).getVotingAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    return Scaffold(
      appBar: CustomSecondaryAppBar(scaffoldKey: scaffoldKey),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: Consumer<VotingAllProvider>(
            builder: (context, provider, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  const Center(
                    child: Text(
                      'Abstimmungen',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Expanded(
                    child:
                        provider.isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : provider.errorMessage != null
                            ? Center(child: Text(provider.errorMessage!))
                            : provider.votingList.isEmpty
                            ? const Center(child: Text('No votings found'))
                            : ListView.builder(
                              itemCount: provider.votingList.length,
                              itemBuilder: (context, index) {
                                final voting = provider.votingList[index];
                                return _buildHistoryTile(
                                  image: _getImageForType(voting.type),
                                  title: voting.title ?? 'Untitled',
                                  subtitle: _formatDate(voting.createdAt),
                                  onTap: () {
                                    // Navigate to details and fetch voting details
                                    Navigator.pushNamed(
                                      context,
                                      RouteName.votingDetailScreen,
                                    );
                                    if (voting.id != null) {
                                      Provider.of<VotingAllProvider>(
                                        context,
                                        listen: false,
                                      ).getVotingDetail(voting.id!.toString());
                                    }
                                  },
                                );
                              },
                            ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryTile({
    required String image,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap, // Use the onTap passed from ListView.builder
      child: Container(
        height: 100.h,
        margin: EdgeInsets.symmetric(vertical: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12.r),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(
            title,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(subtitle, style: TextStyle(fontSize: 14.sp)),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: onTap,
        ),
      ),
    );
  }

  String _getImageForType(String? type) {
    switch (type) {
      case 'RESTAURANT':
        return 'assets/images/restaurant.png';
      case 'CLUB':
        return 'assets/images/clubs.png';
      case 'EVENT':
        return 'assets/images/events.png';
      case 'PARTY':
        return 'assets/images/party_night.png';
      case 'THEATER':
        return 'assets/images/theater.png';
      default:
        return 'assets/images/default.png';
    }
  }

  String _formatDate(String? createdAt) {
    if (createdAt == null) return 'N/A';
    try {
      final dateTime = DateTime.parse(createdAt);
      return "${dateTime.day.toString().padLeft(2, '0')}.${dateTime.month.toString().padLeft(2, '0')}., ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')} Uhr";
    } catch (e) {
      return 'Invalid date';
    }
  }
}
