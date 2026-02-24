import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'post_card.dart';
import 'theme/app_theme.dart';
import 'theme/theme_provider.dart';
import 'right_sidebar.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  // Sample stories data
  static final List<Map<String, dynamic>> _stories = [
    {
      'username': 'alice',
      'icon': Icons.person,
      'hasStory': true,
    },
    {
      'username': 'bob',
      'icon': Icons.person,
      'hasStory': true,
    },
    {
      'username': 'charlie',
      'icon': Icons.person,
      'hasStory': false,
    },
    {
      'username': 'diana',
      'icon': Icons.person,
      'hasStory': true,
    },
    {
      'username': 'eva',
      'icon': Icons.person,
      'hasStory': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Important for the floating nav bar effect
      appBar: _buildGlassAppBar(),
      body: Row(
        children: [
          const FloatingSideNav(),
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Stories Section (Separated like Facebook)
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(16, 20, 16, 8),
                    height: 100,
                    child: Row(
                      children: [
                        const Icon(Icons.play_circle, color: Colors.white70, size: 20),
                        const SizedBox(width: 12),
                        const Text(
                          'Stories',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Story Avatars
                        Expanded(
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _stories.length,
                            itemBuilder: (context, index) {
                              final story = _stories[index];
                              return Container(
                                margin: const EdgeInsets.only(right: 12),
                                child: Column(
                                  children: [
                                    // Story Avatar
                                    Container(
                                      width: 60,
                                      height: 60,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.purple,
                                            Colors.blue,
                                          ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                      ),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            width: 55,
                                            height: 55,
                                            decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white.withOpacity(0.3),
                                            ),
                                          ),
                                          Icon(
                                            story['icon'],
                                            color: Colors.white,
                                            size: 25,
                                          ),
                                          // Story Ring for active stories
                                          if (story['hasStory'])
                                            Positioned(
                                              top: 3,
                                              right: 3,
                                              child: Container(
                                                width: 15,
                                                height: 15,
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: Colors.pink,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    // Story Username
                                    Text(
                                      story['username'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Welcome Header Section
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.purple.withOpacity(0.1),
                          Colors.blue.withOpacity(0.1),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Colors.purple, Colors.blue],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: const Icon(Icons.auto_awesome, color: Colors.white),
                        ),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Welcome to INTS TO HAM',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const Text(
                                'Share your creative moments',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverList.builder(
                  itemCount: 20,
                  itemBuilder: (context, index) {
                    // Cycle through post types with more video content
                    final types = [
                      PostType.video,    // More videos
                      PostType.image, 
                      PostType.text, 
                      PostType.video,    // Another video
                      PostType.image,
                      PostType.video,    // Another video
                      PostType.text,
                      PostType.video,    // Another video
                      PostType.image,
                    ];
                    return Container(
                      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: PostCard(type: types[index % types.length]),
                    );
                  },
                ),
              ],
            ),
          ),
          const RightSidebar(),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildGlassAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(70),
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: AppBar(
                backgroundColor: themeProvider.isDarkMode 
                    ? Colors.white.withOpacity(0.03)
                    : Colors.black.withOpacity(0.03),
                elevation: 0,
                centerTitle: false,
                title: const Text(
                  'INTS TO HAM',
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    fontSize: 22,
                  ),
                ),
                actions: [
                  IconButton(
                    onPressed: () {}, 
                    icon: Icon(
                      Icons.search_rounded,
                      color: themeProvider.isDarkMode ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  IconButton(
                    onPressed: () {}, 
                    icon: Icon(
                      Icons.menu,
                      color: themeProvider.isDarkMode ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      themeProvider.toggleTheme();
                    },
                    icon: Icon(
                      themeProvider.isDarkMode 
                          ? Icons.light_mode_rounded 
                          : Icons.dark_mode_rounded,
                      color: themeProvider.isDarkMode ? Colors.white70 : Colors.black87,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 16, left: 8),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=me'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class FloatingSideNav extends StatefulWidget {
  const FloatingSideNav({super.key});

  @override
  State<FloatingSideNav> createState() => _FloatingSideNavState();
}

class _FloatingSideNavState extends State<FloatingSideNav> {
  bool _isHovered = false;
  bool _isNearSidebar = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() {
        _isNearSidebar = true;
        _isHovered = true;
      }),
      onExit: (_) => setState(() {
        _isNearSidebar = false;
        _isHovered = false;
      }),
      child: Container(
        width: 70,
        margin: const EdgeInsets.fromLTRB(24, 80, 24, 30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: _isNearSidebar || _isHovered ? 70 : 0,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: _isNearSidebar || _isHovered ? 1.0 : 0.0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavButton(icon: Icons.home, onPressed: () {}, color: Colors.blueAccent),
                _buildNavButton(icon: Icons.movie_outlined, onPressed: () {}),
                _buildAddButton(),
                _buildNavButton(icon: Icons.message_outlined, onPressed: () {}),
                _buildNavButton(icon: Icons.notifications_outlined, onPressed: () {}),
                _buildNavButton(icon: Icons.person_outline, onPressed: () {}),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavButton({required IconData icon, required VoidCallback onPressed, Color? color}) {
    bool isHovered = false;
    
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return StatefulBuilder(
          builder: (context, setState) {
            return MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => isHovered = true),
              onExit: (_) => setState(() => isHovered = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.all(color != null ? 12 : 8),
                decoration: BoxDecoration(
                  color: color != null ? color.withOpacity(0.1) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: AnimatedScale(
                  duration: const Duration(milliseconds: 150),
                  scale: 1.0,
                  child: AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: isHovered ? 1.0 : 0.2, // Hidden by default, visible on hover
                    child: IconButton(
                      onPressed: onPressed,
                      icon: Icon(
                        icon, 
                        color: color ?? (themeProvider.isDarkMode ? Colors.white70 : Colors.black87), 
                        size: 24,
                      ),
                      splashRadius: 25,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildAddButton() {
    bool isHovered = false;
    
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return StatefulBuilder(
          builder: (context, setState) {
            return MouseRegion(
              cursor: SystemMouseCursors.click,
              onEnter: (_) => setState(() => isHovered = true),
              onExit: (_) => setState(() => isHovered = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Colors.purpleAccent, Colors.blueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: isHovered ? 1.0 : 0.2, // Hidden by default, visible on hover
                  child: const Icon(Icons.add, color: Colors.white),
                ),
              ),
            );
          },
        );
      },
    );
  }
}