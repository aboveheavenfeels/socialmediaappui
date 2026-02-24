import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/theme_provider.dart';

enum PostType { image, video, text }

class PostCard extends StatelessWidget {
  final PostType type;

  const PostCard({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          margin: const EdgeInsets.only(bottom: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            // Animated gradient border simulation
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: themeProvider.isDarkMode ? [
                Colors.white.withOpacity(0.15),
                Colors.white.withOpacity(0.02),
              ] : [
                Colors.black.withOpacity(0.15),
                Colors.black.withOpacity(0.02),
              ],
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                color: themeProvider.isDarkMode ? Colors.black.withOpacity(0.05) : Colors.white.withOpacity(0.05), // Theme-aware background
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    _buildContent(),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.purple.withOpacity(0.1),
                Colors.blue.withOpacity(0.1),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(32),
              topRight: Radius.circular(32),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Colors.purple, Colors.blue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Icon(Icons.restaurant, color: themeProvider.isDarkMode ? Colors.white : Colors.black87, size: 20), // Theme-aware ham icon
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ham_master', 
                      style: TextStyle(
                        fontWeight: FontWeight.bold, 
                        fontSize: 14,
                        color: themeProvider.isDarkMode ? Colors.white : Colors.black87, // Theme-aware username
                      ),
                    ),
                    Text(
                      'Ham Kitchen', 
                      style: TextStyle(
                        fontSize: 11, 
                        color: themeProvider.isDarkMode ? Colors.white70 : Colors.black54, // Theme-aware location
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.more_vert, 
                color: themeProvider.isDarkMode ? Colors.white70 : Colors.black54, // Already theme-aware
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildContent() {
    if (type == PostType.text) {
      final hamTexts = [
        "🐷 Today's special: Honey-glazed ham with a hint of smoke! Perfect for Sunday brunch 🍯 #HamSunday #BrunchGoals",
        "🥓 Just discovered the ultimate ham sandwich recipe - 3 layers of perfection! #HamRecipe #SandwichArt",
        "🐷 Ham lovers unite! This cured ham has been aging for 18 months - worth every bite! 🍖 #AgedHam #Foodie",
        "🥓 Breakfast goals: Scrambled eggs with diced ham - the classic combo never fails! 🍳 #BreakfastHam #MorningVibes",
        "🐷 Pro tip: Wrap your ham in bacon for the ultimate pork experience! 🥓 #BaconWrapped #HamHacks",
      ];
      
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        child: Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            return Text(
              hamTexts[type.index % hamTexts.length],
              style: TextStyle(
                fontSize: 17, 
                height: 1.5, 
                fontWeight: FontWeight.w300,
                color: themeProvider.isDarkMode ? Colors.white : Colors.black87, // Theme-aware text color
              ),
            );
          },
        ),
      );
    }

    return AspectRatio(
      aspectRatio: type == PostType.image ? 1 : 16 / 9,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.network(
            'https://picsum.photos/seed/deliciousham${type.index + 50}/800/800',
            fit: BoxFit.cover,
            width: double.infinity,
          ),
          if (type == PostType.video)
            CircleAvatar(
              backgroundColor: Colors.white.withOpacity(0.2),
              radius: 30,
              child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 40),
            ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              _interactionButton(Icons.favorite_rounded, '1.2k', Colors.pinkAccent),
              const SizedBox(width: 12),
              _interactionButton(Icons.chat_bubble_outline_rounded, '45', themeProvider.isDarkMode ? Colors.white : Colors.black87),
              const Spacer(),
              Icon(Icons.bookmark_border_rounded, color: themeProvider.isDarkMode ? Colors.white70 : Colors.black54),
            ],
          ),
        );
      },
    );
  }

  Widget _interactionButton(IconData icon, String count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.07),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 6),
          Text(count, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}