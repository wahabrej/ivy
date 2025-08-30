import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../cors/themes/app_colors.dart';
import '../../models/voting_detail_model.dart';
import '../../view_models/voting_all_provider.dart';
import '../widget/custom_secondary_app_bar.dart';

class VotingDetailScreen extends StatelessWidget {
  VotingDetailScreen({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: CustomSecondaryAppBar(scaffoldKey: _scaffoldKey),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Consumer<VotingAllProvider>(
            builder: (context, provider, child) {
              final VotingDetailModel? voting = provider.votingDetailModel;

              if (provider.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (provider.errorMessage != null) {
                return Center(child: Text(provider.errorMessage!));
              }
              if (voting == null) {
                return const Center(child: Text('No voting details found'));
              }

              final String title = voting.title ?? 'Untitled';
              final String type = voting.type ?? 'N/A';
              final String created = _formatFullDate(voting.createdAt);
              final List<Options> options = voting.options ?? [];
              final List<InvitedFriends> friends = voting.invitedFriends ?? [];
              final List<TimeSlots> timeSlots = voting.timeSlots ?? [];

              // Try to pick a hero image from the first restaurant option (fallback to placeholder)
              final String hero = _pickHeroImage(options) ??
                  'https://placehold.co/1200x800/EEEEEE/888888?text=Voting';

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10.h),

                    // ===== Header image with top-right badge (same vibe) =====
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(16.r),
                          child: Image.network(
                            hero,
                            height: 220.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              height: 220.h,
                              color: Colors.grey[300],
                              alignment: Alignment.center,
                              child: const Icon(Icons.broken_image),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 16.w,
                          child: Container(
                            height: 36.h,
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.55),
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(8.r),
                                bottomRight: Radius.circular(8.r),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.how_to_vote, color: Colors.white, size: 18),
                                SizedBox(width: 6.w),
                                Text(
                                  type,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.h),

                    // ===== Title & meta =====
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 30.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: [
                        Icon(Icons.category_outlined, size: 18.sp, color: Colors.black54),
                        SizedBox(width: 6.w),
                        Text('Type: $type', style: TextStyle(fontSize: 14.sp, color: Colors.black54)),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 18.sp, color: Colors.black54),
                        SizedBox(width: 6.w),
                        Text('Created: $created', style: TextStyle(fontSize: 14.sp, color: Colors.black54)),
                      ],
                    ),
                    SizedBox(height: 16.h),

                    // ===== Created By =====
                    _sectionTitle('Created By'),
                    _CreatorCard(voting.createdBy),

                    SizedBox(height: 20.h),

                    // ===== Invited Friends =====
                    _sectionTitle('Invited Friends'),
                    _InvitedFriendsList(friends: friends),

                    SizedBox(height: 20.h),

                    // ===== Options (restaurants/events) =====
                    _sectionTitle('Options'),
                    _OptionsList(options: options),

                    SizedBox(height: 20.h),

                    // ===== Time Slots =====
                    _sectionTitle('Time Slots'),
                    _TimeSlotsList(timeSlots: timeSlots),
                    SizedBox(height: 8.h),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // ---------- helpers / shared UI ----------

  Widget _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  static String _formatFullDate(String? iso) {
    if (iso == null || iso.isEmpty) return '—';
    try {
      final dt = DateTime.parse(iso);
      return DateFormat('EEE, dd MMM yyyy • hh:mm a').format(dt);
    } catch (_) {
      return iso;
    }
  }

  static String _formatShortDate(String? iso) {
    if (iso == null || iso.isEmpty) return 'N/A';
    try {
      final dt = DateTime.parse(iso);
      return "${dt.day.toString().padLeft(2, '0')}.${dt.month.toString().padLeft(2, '0')}., "
          "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')} Uhr";
    } catch (_) {
      return 'Invalid date';
    }
  }

  static String? _pickHeroImage(List<Options> options) {
    for (final o in options) {
      final imgs = o.restaurant?.images;
      if (imgs != null && imgs.isNotEmpty) {
        return imgs.first;
      }
    }
    return null;
  }
}

// ================== PARTIALS ==================

class _CreatorCard extends StatelessWidget {
  final CreatedBy? creator;
  const _CreatorCard(this.creator);

  @override
  Widget build(BuildContext context) {
    if (creator == null) {
      return Text('No creator information available',
          style: TextStyle(fontSize: 16.sp, color: Colors.grey.shade600));
    }

    final String name = '${creator!.firstName ?? ''} ${creator!.lastName ?? ''}'.trim();
    final String email = creator!.email ?? 'N/A';
    final String initials = _initials(creator!.firstName, creator!.lastName);

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            CircleAvatar(radius: 22.r, child: Text(initials)),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
                  Text('Email: $email', style: TextStyle(fontSize: 14.sp, color: Colors.black54)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _initials(String? f, String? l) {
    final parts = '${f ?? ''} ${l ?? ''}'.trim().split(' ').where((e) => e.isNotEmpty);
    return parts.map((e) => e[0]).take(2).join().toUpperCase();
  }
}

class _InvitedFriendsList extends StatelessWidget {
  final List<InvitedFriends> friends;
  const _InvitedFriendsList({required this.friends});

  @override
  Widget build(BuildContext context) {
    if (friends.isEmpty) {
      return Text('No invited friends',
          style: TextStyle(fontSize: 16.sp, color: Colors.grey.shade600));
    }

    return ListView.separated(
      separatorBuilder: (_, __) => SizedBox(height: 8.h),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: friends.length,
      itemBuilder: (context, index) {
        final f = friends[index];
        final String name = '${f.firstName ?? ''} ${f.lastName ?? ''}'.trim();
        final String initials = _initials(f.firstName, f.lastName);

        return Card(
          elevation: 0,
          color: Colors.grey.shade100,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
          child: Padding(
            padding: EdgeInsets.all(10.w),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundImage: (f.profilePictureUrl != null && f.profilePictureUrl!.isNotEmpty)
                      ? NetworkImage(f.profilePictureUrl!)
                      : null,
                  child: (f.profilePictureUrl == null || f.profilePictureUrl!.isEmpty)
                      ? Text(initials)
                      : null,
                ),
                SizedBox(width: 10.w),
                Expanded(child: Text(name, style: TextStyle(fontSize: 16.sp))),
              ],
            ),
          ),
        );
      },
    );
  }

  static String _initials(String? f, String? l) {
    final parts = '${f ?? ''} ${l ?? ''}'.trim().split(' ').where((e) => e.isNotEmpty);
    return parts.map((e) => e[0]).take(2).join().toUpperCase();
  }
}

class _OptionsList extends StatelessWidget {
  final List<Options> options;
  const _OptionsList({required this.options});

  @override
  Widget build(BuildContext context) {
    if (options.isEmpty) {
      return Text('No options available',
          style: TextStyle(fontSize: 16.sp, color: Colors.grey.shade600));
    }

    return ListView.separated(
      separatorBuilder: (_, __) => SizedBox(height: 8.h),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: options.length,
      itemBuilder: (context, index) {
        final o = options[index];
        final rest = o.restaurant;
        final voters = o.voters ?? [];
        final votes = o.voteCount ?? voters.length;

        final String title = (rest != null)
            ? (rest.name ?? 'Unnamed Restaurant')
            : (o.event != null ? 'Event: ${o.event}' : 'Option');
        final String? city = rest?.address?.city;
        final String? image = (rest?.images?.isNotEmpty ?? false) ? rest!.images!.first : null;

        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: image != null
                          ? Image.network(
                        image,
                        width: 72.w,
                        height: 60.h,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _imageFallback(),
                      )
                          : _imageFallback(),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
                          if (city != null && city.isNotEmpty)
                            Text(city, style: TextStyle(fontSize: 13.sp, color: Colors.black54)),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.how_to_vote, size: 16, color: AppColors.primary),
                          SizedBox(width: 6.w),
                          Text('$votes', style: const TextStyle(color: AppColors.primary)),
                        ],
                      ),
                    ),
                  ],
                ),
                if (voters.isNotEmpty) ...[
                  SizedBox(height: 10.h),
                  Text('Voters:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: -4.h,
                    children: voters
                        .map((v) => Chip(
                      label: Text(
                        '${v.firstName ?? ''} ${v.lastName ?? ''}'.trim(),
                        style: TextStyle(fontSize: 12.sp),
                      ),
                    ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _imageFallback() => Container(
    width: 72.w,
    height: 60.h,
    color: Colors.grey.shade200,
    alignment: Alignment.center,
    child: const Icon(Icons.broken_image, color: Colors.grey),
  );
}

class _TimeSlotsList extends StatelessWidget {
  final List<TimeSlots> timeSlots;
  const _TimeSlotsList({required this.timeSlots});

  @override
  Widget build(BuildContext context) {
    if (timeSlots.isEmpty) {
      return Text('No time slots available',
          style: TextStyle(fontSize: 16.sp, color: Colors.grey.shade600));
    }

    return ListView.separated(
      separatorBuilder: (_, __) => SizedBox(height: 8.h),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: timeSlots.length,
      itemBuilder: (context, index) {
        final s = timeSlots[index];
        final voters = s.voters ?? [];
        final votes = s.voteCount ?? voters.length;

        return Card(
          elevation: 1,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.schedule, size: 18, color: AppColors.primary),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        VotingDetailScreen._formatShortDate(s.proposedTime),
                        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.how_to_vote, size: 16, color: AppColors.primary),
                          SizedBox(width: 6.w),
                          Text('$votes', style: const TextStyle(color: AppColors.primary)),
                        ],
                      ),
                    ),
                  ],
                ),
                if (voters.isNotEmpty) ...[
                  SizedBox(height: 10.h),
                  Text('Voters:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: -4.h,
                    children: voters
                        .map((v) => Chip(
                      label: Text(
                        '${v.firstName ?? ''} ${v.lastName ?? ''}'.trim(),
                        style: TextStyle(fontSize: 12.sp),
                      ),
                    ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
