import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../cors/themes/app_colors.dart';
import '../../view/widget/custom_secondary_app_bar.dart';
import '../../models/review_user_model.dart';

class ReviewDetailScreen extends StatelessWidget {
  final ReviewUserModel? data;
  ReviewDetailScreen({super.key, this.data});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  String _safeFormatDate(String? iso) {
    if (iso == null || iso.isEmpty) return '—';
    try {
      final dt = DateTime.parse(iso);
      return DateFormat('EEE, dd MMM yyyy • hh:mm a').format(dt);
    } catch (_) {
      return iso;
    }
  }

  Future<void> _openExternal(String url) async {
    final uri = Uri.parse(url.trim());
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final arg = ModalRoute.of(context)?.settings.arguments;
    final ReviewUserModel? model = data ?? (arg is ReviewUserModel ? arg : null);

    final r = model?.restaurantDTO;
    final u = model?.userDTO;
    final rv = model?.reviewDTO;

    if (r == null) {
      return Scaffold(
        key: _scaffoldKey,
        appBar: CustomSecondaryAppBar(scaffoldKey: _scaffoldKey),
        body: const Center(child: Text('No restaurant data')),
      );
    }

    // ------- normalized values (match other screens) -------
    final String imageUrl = (r.images?.isNotEmpty ?? false)
        ? r.images!.first
        : 'https://media.istockphoto.com/id/1457433817/photo/group-of-healthy-food-for-flexitarian-diet.jpg?s=612x612&w=0&k=20&c=v48RE0ZNWpMZOlSp13KdF1yFDmidorO2pZTu2Idmd3M=';

    final String name = r.name ?? 'Unbekannt';
    final String description = (r.description ?? '').trim();
    final String priceRange = r.priceRange ?? 'N/A';

    final double rating = (rv?.rating ?? 0).toDouble().clamp(0, 5);
    final double scoreProgress = (rating / 5.0).clamp(0, 1);

    final String? website = (r.website ?? '').isNotEmpty ? r.website : null;
    final String? menuUrl =
    (r.menuUrl?.isNotEmpty ?? false) ? r.menuUrl!.first : null;

    return Scaffold(
      key: _scaffoldKey,
      appBar: CustomSecondaryAppBar(scaffoldKey: _scaffoldKey),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Stack(
          children: [
            ListView(
              children: [
                SizedBox(height: 50.h),

                // Header carousel + rating badge (same look)
                Stack(
                  children: [
                    _HeaderImages(images: r.images),
                    Positioned(
                      right: 16.w,
                      child: Container(
                        height: 40.h,
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.5),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(8.r),
                            bottomRight: Radius.circular(8.r),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.star, color: Colors.white, size: 18.w),
                            SizedBox(width: 6.w),
                            Text(
                              rating.toStringAsFixed(1),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: _TitleAndAddress(restaurant: r),
                ),

                if (description.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      description,
                      style: TextStyle(fontSize: 16.sp, height: 1.5, color: Colors.black54),
                    ),
                  ),

                SizedBox(height: 24.h),

                // Ratings & Price row (same)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Ratings
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Bewertungen',
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.black87)),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              _buildStarRow(rating),
                              SizedBox(width: 12.w),
                              Text(
                                '${rating.toStringAsFixed(1)}/5',
                                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black87),
                              ),
                            ],
                          ),
                        ],
                      ),
                      // Price
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Preiskategorie',
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.black87)),
                          SizedBox(height: 8.h),
                          Text(priceRange,
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black87)),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24.h),

                // Score & Distance
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Score
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Score für dich',
                                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.black87)),
                            SizedBox(height: 8.h),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 180.w,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4.r),
                                    child: LinearProgressIndicator(
                                      value: scoreProgress,
                                      backgroundColor: Colors.grey.withOpacity(0.2),
                                      valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                                      minHeight: 20.0,
                                    ),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  rating.toStringAsFixed(1),
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Distance placeholder
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('Entfernung',
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600, color: Colors.black87)),
                          SizedBox(height: 8.h),
                          Text('Ca. 2 km',
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black87)),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 24.h),

                // Quick Facts
                if (_hasQuickFacts(r))
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _QuickFactsChips(restaurant: r),
                  ),

                SizedBox(height: 16.h),

                // Meta groups
                if ((r.cuisines?.isNotEmpty ?? false) ||
                    (r.ambiences?.isNotEmpty ?? false) ||
                    (r.paymentOptions?.isNotEmpty ?? false))
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _MetaGroups(restaurant: r),
                  ),

                SizedBox(height: 16.h),

                // Opening hours
                if (r.openingHours?.isNotEmpty ?? false)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _OpeningHoursList(openingHours: r.openingHours!),
                  ),

                SizedBox(height: 16.h),

                // Friend’s Review
                if (rv != null || u != null)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
                      child: Padding(
                        padding: EdgeInsets.all(14.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Friend’s Review',
                                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600)),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 18.r,
                                  child: Text(
                                    (('${u?.firstName ?? ''} ${u?.lastName ?? ''}').trim())
                                        .split(' ')
                                        .where((e) => e.isNotEmpty)
                                        .map((e) => e[0])
                                        .take(2)
                                        .join()
                                        .toUpperCase(),
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${u?.firstName ?? ''} ${u?.lastName ?? ''}'.trim(),
                                        style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp),
                                      ),
                                      if (rv?.createdAt != null)
                                        Text(_safeFormatDate(rv!.createdAt),
                                            style: const TextStyle(color: Colors.black54)),
                                    ],
                                  ),
                                ),
                                if (rv?.rating != null) _buildStarRow((rv!.rating ?? 0).toDouble()),
                              ],
                            ),
                            if ((rv?.comment ?? '').isNotEmpty) ...[
                              SizedBox(height: 10.h),
                              Text(rv!.comment!, style: TextStyle(fontSize: 15.sp)),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),

                // Links
                if (menuUrl != null || website != null) ...[
                  SizedBox(height: 16.h),
                  if (menuUrl != null)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: GestureDetector(
                        onTap: () => _openExternal(menuUrl),
                        child: Text(
                          'Jetzt Speisekarte anschauen',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  if (website != null) SizedBox(height: 8.h),
                  if (website != null)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: GestureDetector(
                        onTap: () => _openExternal(website),
                        child: Text(
                          'Website besuchen',
                          style: TextStyle(
                            fontSize: 16.sp,
                            color: Colors.black,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  SizedBox(height: 20.h),
                ],

                SizedBox(height: 24.h),
              ],
            ),
          ],
        ),
      ),
    );
  }

  bool _hasQuickFacts(RestaurantDTO r) {
    return (r.priceRange?.isNotEmpty ?? false) ||
        r.suitableVegetarian == 1 ||
        r.suitableVegan == 1 ||
        (r.parkingInfo == true) ||
        (r.outdoorSeating == true) ||
        (r.kidFriendly == true) ||
        (r.dogsAllowed == true) ||
        ((r.michelinStars ?? 0) > 0);
  }

  // same star style as the other screen (supports halves)
  Widget _buildStarRow(double rating) {
    final full = rating.floor();
    final hasHalf = (rating - full) >= 0.5;
    return Row(
      children: List.generate(5, (i) {
        if (i < full) {
          return Icon(Icons.star, color: AppColors.primary, size: 20.w);
        } else if (i == full && hasHalf) {
          return Icon(Icons.star_half, color: AppColors.primary, size: 20.w);
        } else {
          return Icon(Icons.star_border, color: AppColors.primary, size: 20.w);
        }
      }),
    );
  }
}

// ======= PARTIALS (lightly tweaked for spacing) =======

class _HeaderImages extends StatelessWidget {
  final List<String>? images;
  const _HeaderImages({required this.images});

  @override
  Widget build(BuildContext context) {
    final list = images ?? [];
    final hero = list.isNotEmpty
        ? list.first
        : 'https://placehold.co/1200x800/000000/FFFFFF?text=Restaurant';

    return SizedBox(
      height: 250.h,
      child: (list.length <= 1)
          ? Image.network(
        hero,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          color: Colors.grey[300],
          alignment: Alignment.center,
          child: const Icon(Icons.broken_image),
        ),
      )
          : PageView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) => Image.network(
          list[i],
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            color: Colors.grey[300],
            alignment: Alignment.center,
            child: const Icon(Icons.broken_image),
          ),
        ),
      ),
    );
  }
}

class _TitleAndAddress extends StatelessWidget {
  final RestaurantDTO restaurant;
  const _TitleAndAddress({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final a = restaurant.address;
    final parts = [
      if ((a?.street ?? '').isNotEmpty) a!.street!,
      if ((a?.houseNumber ?? '').isNotEmpty) a!.houseNumber!,
      if ((a?.addressLine2 ?? '').isNotEmpty) a!.addressLine2!,
      if ((a?.district ?? '').isNotEmpty) a!.district!,
      if ((a?.city ?? '').isNotEmpty) a!.city!,
      if ((a?.postalCode ?? '').isNotEmpty) a!.postalCode!,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          restaurant.name ?? 'Unnamed',
          style: TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        SizedBox(height: 6.h),
        if (parts.isNotEmpty)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.location_on_outlined, size: 18),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  parts.join(', '),
                  style: TextStyle(fontSize: 14.sp, color: Colors.black54),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _QuickFactsChips extends StatelessWidget {
  final RestaurantDTO restaurant;
  const _QuickFactsChips({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final chips = <String>[];
    if ((restaurant.priceRange ?? '').isNotEmpty) chips.add('Price: ${restaurant.priceRange}');
    if (restaurant.suitableVegetarian == 1) chips.add('Vegetarian');
    if (restaurant.suitableVegan == 1) chips.add('Vegan');
    if (restaurant.parkingInfo == true) chips.add('Parking');
    if (restaurant.outdoorSeating == true) chips.add('Outdoor seating');
    if (restaurant.kidFriendly == true) chips.add('Kid-friendly');
    if (restaurant.dogsAllowed == true) chips.add('Dogs allowed');
    if ((restaurant.michelinStars ?? 0) > 0) chips.add('${restaurant.michelinStars}★ Michelin');

    return Wrap(
      spacing: 8.w,
      runSpacing: -6.h,
      children: chips.map((c) => Chip(label: Text(c))).toList(),
    );
  }
}

class _MetaGroups extends StatelessWidget {
  final RestaurantDTO restaurant;
  const _MetaGroups({required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final title = (String t) =>
        Text(t, style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (restaurant.cuisines?.isNotEmpty ?? false) ...[
          title('Cuisines'),
          SizedBox(height: 8.h),
          Wrap(
            spacing: 8.w,
            children: restaurant.cuisines!.map((e) => Chip(label: Text(e))).toList(),
          ),
          SizedBox(height: 16.h),
        ],
        if (restaurant.ambiences?.isNotEmpty ?? false) ...[
          title('Ambience'),
          SizedBox(height: 8.h),
          Wrap(
            spacing: 8.w,
            children: restaurant.ambiences!.map((e) => Chip(label: Text(e))).toList(),
          ),
          SizedBox(height: 16.h),
        ],
        if (restaurant.paymentOptions?.isNotEmpty ?? false) ...[
          title('Payment Options'),
          SizedBox(height: 8.h),
          Wrap(
            spacing: 8.w,
            children: restaurant.paymentOptions!.map((e) => Chip(label: Text(e))).toList(),
          ),
        ],
      ],
    );
  }
}

class _OpeningHoursList extends StatelessWidget {
  final List<OpeningHours> openingHours;
  const _OpeningHoursList({required this.openingHours});

  String _formatHours(OpeningHours oh) {
    final p1 = '${oh.openTime ?? '—'} - ${oh.closeTime ?? '—'}';
    final p2 = (oh.openTime2 != null || oh.closeTime2 != null)
        ? ' | ${oh.openTime2 ?? '—'} - ${oh.closeTime2 ?? '—'}'
        : '';
    return '$p1$p2';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Opening Hours', style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 8.h),
        ...openingHours.map(
              (oh) => ListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            leading: const Icon(Icons.schedule, size: 18),
            title: Text(oh.dayOfWeek ?? ''),
            subtitle: Text(_formatHours(oh)),
          ),
        ),
      ],
    );
  }
}
