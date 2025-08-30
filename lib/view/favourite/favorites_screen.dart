import 'package:flutter/material.dart';
import 'package:ivy/view/favourite/widget/favorite_card.dart';
import 'package:ivy/view/widget/custom_secondary_app_bar.dart';
import 'package:provider/provider.dart';
import '../../view_models/favorite_resturent_provider.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showJumpToBottom = false;

  static const _tol = 4.0; // tolerance to avoid flicker

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Provider.of<FavoriteRestaurantProvider>(context, listen: false)
          .getFavoriteRestaurants();
      // Ensure scroll state recalculates after load
      _scrollListener();
    });
  }

  void _scrollListener() {
    if (!_scrollController.hasClients) return;

    final pos = _scrollController.position;
    final isScrollable = pos.maxScrollExtent > 0;
    final isAtTop = pos.pixels <= pos.minScrollExtent + _tol;
    final isAtBottom = pos.pixels >= pos.maxScrollExtent - _tol;

    final shouldShow = isScrollable && !isAtTop && !isAtBottom;

    if (shouldShow != _showJumpToBottom) {
      setState(() => _showJumpToBottom = shouldShow);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomSecondaryAppBar(scaffoldKey: scaffoldKey),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 44.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Deine Favoriten',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              Consumer<FavoriteRestaurantProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (provider.errorMessage != null) {
                    return Center(
                      child: Text(
                        provider.errorMessage!,
                        style: const TextStyle(color: Colors.red, fontSize: 16),
                      ),
                    );
                  }
                  if (provider.favoriteRestaurants.isEmpty) {
                    return const Center(
                      child: Text(
                        'No favorite restaurants found',
                        style: TextStyle(fontSize: 16),
                      ),
                    );
                  }

                  // after list builds, re-check scroll
                  WidgetsBinding.instance.addPostFrameCallback((_) => _scrollListener());

                  return Column(
                    children: List.generate(
                      provider.favoriteRestaurants.length,
                          (index) => Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: FavoriteCard(item: provider.favoriteRestaurants[index]),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),

      // Show only if scrollable, not at top, not at bottom
      floatingActionButton: _showJumpToBottom
          ? GestureDetector(
        onTap: () {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
            );
          }
        },
        child: SafeArea(
          minimum: const EdgeInsets.only(bottom: 20),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 160),
            opacity: _showJumpToBottom ? 1 : 0,
            child: Container(
              padding: const EdgeInsets.all(2.0),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black54,
              ),
              child: const Icon(
                Icons.keyboard_double_arrow_down_outlined,
                color: Colors.white,
              ),
            ),
          ),
        ),
      )
          : null,
    );
  }
}
