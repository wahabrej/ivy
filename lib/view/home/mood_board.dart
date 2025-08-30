import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';

import 'package:ivy/cors/routes/routes_name.dart';
import '../../cors/constants/api_endpoints.dart';
import '../../view_models/mood_board_screen_provider.dart';

class MoodBoard extends StatefulWidget {
  const MoodBoard({super.key});

  @override
  State<MoodBoard> createState() => _MoodBoardState();
}

class _MoodBoardState extends State<MoodBoard> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MoodBoardScreenProvider>().getMoodBoard();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MoodBoardScreenProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.error != null) {
          return Center(child: Text(provider.error!));
        }

        final items = provider.moodBoards;
        // guard for empty
        if (items.isEmpty) {
          return Padding(
            padding: EdgeInsets.all(16.w),
            child: const Center(child: Text('No boards found')),
          );
        }

        // Generate a safe span plan for crossAxis = 3
        final spans = _generateSpans(items.length, crossAxisCount: 3);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 12.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Text(
                'Das können dir gefallen:',
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
            SizedBox(height: 10.h),

            // Pretty container wrapper
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Container(
                padding: EdgeInsets.all(15.w),
                decoration: BoxDecoration(
                  color: const Color(0xffF9F3EB),
                  borderRadius: BorderRadius.circular(15.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2.r,
                      blurRadius: 5.r,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: StaggeredGrid.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8.h,
                  crossAxisSpacing: 8.w,
                  children: List.generate(items.length, (index) {
                    final board = items[index];

                    String imageUrl = board.imageUrl ?? '';
                    if (imageUrl.startsWith("static/")) {
                      imageUrl = imageUrl.replaceFirst("static/", "");
                    }
                    if (!imageUrl.startsWith("http")) {
                      imageUrl = "${ApiEndpoints.baseUrl}/$imageUrl";
                    }

                    // optional: stable variance inside the card itself
                    final rng = Random(index);
                    final aspect = (rng.nextDouble() * 0.6) + 0.9; // 0.9–1.5

                    final span = spans[index];

                    return StaggeredGridTile.count(
                      crossAxisCellCount: span.cross,
                      mainAxisCellCount: span.main,
                      child: AspectRatio(
                        aspectRatio: aspect,
                        child: _buildImageCard(
                          id: board.id!,
                          imageUrl: imageUrl,
                          context: context,
                          title: board.name,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),

            SizedBox(height: 16.h),
          ],
        );
      },
    );
  }

  /// Builds one image card
  Widget _buildImageCard({
    required int id,
    required String imageUrl,
    required BuildContext context,
    String? title,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          RouteName.moodBoardDetailScreen,
          arguments: id,
        );
      },
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        child: Stack(
          fit: StackFit.expand,
          children: [
            imageUrl.startsWith('http')
                ? Image.network(
              imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const ColoredBox(
                  color: Color(0x11000000),
                  child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  'assets/images/placeholder.png',
                  fit: BoxFit.cover,
                );
              },
            )
                : Image.asset(imageUrl, fit: BoxFit.cover),
            if (title != null && title.isNotEmpty)
              Positioned(
                bottom: 10.h,
                left: 10.w,
                right: 10.w,
                child: Text(
                  title,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    shadows: [
                      Shadow(
                        blurRadius: 5.r,
                        color: Colors.black.withOpacity(0.5),
                        offset: const Offset(1, 1),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Span {
  final int cross;
  final double main;
  const _Span(this.cross, this.main);
}

List<_Span> _generateSpans(int count, {required int crossAxisCount}) {
  assert(crossAxisCount == 3, 'This helper is tuned for 3 columns');
  final rng = Random(count);
  final spans = <_Span>[];

  int remaining = crossAxisCount;
  for (int i = 0; i < count; i++) {
    if (remaining == 1) {
      final main = rng.nextBool() ? 1.0 : 2.0;
      spans.add(_Span(1, main));
      remaining = 0;
    } else if (remaining == 2) {
      final takeTwoWide = rng.nextBool();
      if (takeTwoWide) {
        final main = rng.nextBool() ? 1.0 : 2.0;
        spans.add(_Span(2, main));
        remaining = 0;
      } else {
        final main = rng.nextBool() ? 1.0 : 2.0;
        spans.add(_Span(1, main));
        remaining = 1;
      }
    } else {
      final startTwo = rng.nextDouble() < 0.4;
      if (startTwo) {
        final main = rng.nextBool() ? 1.0 : 2.0;
        spans.add(_Span(2, main));
        remaining = 1;
      } else {
        final main = rng.nextBool() ? 2.0 : 2.0;
        spans.add(_Span(1, main));
        remaining = 2;
      }
    }
    if (remaining == 0) {
      remaining = crossAxisCount;
    }
  }
  while (remaining > 0 && spans.length < count) {
    spans.add(const _Span(1, 1.0));
    remaining--;
  }
  if (spans.length > count) {
    spans.removeRange(count, spans.length);
  }
  return spans;
}
