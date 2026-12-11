import '../../../../core/widgets/figma_bottom_navigation.dart';
import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/app_top_header.dart';
import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Matches Figma frames `2219:21547` (Inbox · 3) and `2219:21447` (Preferences) 1:1
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // 0 = Inbox · 3, 1 = Preferences
  int _selectedTab = 0;
  String _selectedFilter = 'All';

  // Preferences state
  bool _pushNotifications = true;
  bool _quietHours = true;
  bool _workoutReminders = true;
  bool _mealReminders = true;
  bool _progressWeighIns = true;
  bool _offersUpdates = false;

  final List<Map<String, dynamic>> _todayItems = [
    {
      'icon': Icons.balance_rounded,
      'title': 'Time to weigh in',
      'pro': false,
      'body': 'Log your weight to keep your\ntrend line accurate.',
      'time': '8:00 AM',
      'unread': true,
      'category': 'Progress',
    },
    {
      'icon': Icons.fitness_center_rounded,
      'title': 'Readiness check-in',
      'pro': true,
      'body': 'How did you sleep? Get a score\nbefore you train.',
      'time': '7:30 AM',
      'unread': true,
      'category': 'Workouts',
    },
    {
      'icon': Icons.restaurant_rounded,
      'title': 'Lunch reminder',
      'pro': true,
      'body': 'Log your lunch to stay within\nyour daily calories.',
      'time': '12:30 PM',
      'unread': true,
      'category': 'Meals',
    },
  ];

  final List<Map<String, dynamic>> _earlierItems = [
    {
      'icon': Icons.fitness_center_rounded,
      'title': 'New AI challenge',
      'pro': true,
      'body': '7-day core streak is ready. Join\nbefore Sunday.',
      'time': 'Yesterday',
      'unread': false,
      'category': 'Workouts',
    },
    {
      'icon': Icons.balance_rounded,
      'title': 'You hit a milestone',
      'pro': false,
      'body': '8 lb down since you started. Keep\ngoing.',
      'time': 'Yesterday',
      'unread': false,
      'category': 'Progress',
    },
    {
      'icon': Icons.fitness_center_rounded,
      'title': 'Wind down',
      'pro': true,
      'body': '2 minutes of calm breathing\nbefore bed.',
      'time': 'Mon',
      'unread': false,
      'category': 'Workouts',
    },
    {
      'icon': Icons.workspace_premium_outlined,
      'title': 'Unlock meal plans',
      'pro': false,
      'body': 'Pro gives you personalised meals\nand food logging.',
      'time': 'Sun',
      'unread': false,
      'category': 'Meals',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final unreadCount = _todayItems.where((e) => e['unread'] == true).length;

    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,
      bottomNavigationBar: const FigmaBottomNavigation(selectedIndex: -1),
      body: AppSafeArea(
        child: Stack(
          children: [
            const SneakerBackgroundGraphic(),
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
                  figmaHorizontalInset(context), 110),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Header ("Tuesday, June 10" / "Notification" + 🔔 + 👑 Pro)
                  const AppTopHeader(
                    dateText: 'Tuesday, June 10',
                    title: 'Notification',
                    bellBeforePro: true,
                  ),
                  const SizedBox(height: 24),

                  // Segmented Control: [ Inbox · 3 ] | [ Preferences ]
                  Container(
                    height: 46,
                    padding: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(25.0),
                      border: Border.all(
                        color: const Color(0xFF383838),
                        width: 1.0,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedTab = 0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: _selectedTab == 0
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Inbox · $unreadCount',
                                style: GoogleFonts.outfit(
                                  color: _selectedTab == 0
                                      ? Colors.black
                                      : Colors.white,
                                  fontSize: 12,
                                  height: 18 / 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedTab = 1),
                            child: Container(
                              decoration: BoxDecoration(
                                color: _selectedTab == 1
                                    ? Colors.white
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                'Preferences',
                                style: GoogleFonts.outfit(
                                  color: _selectedTab == 1
                                      ? Colors.black
                                      : Colors.white,
                                  fontSize: 12,
                                  height: 18 / 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  if (_selectedTab == 0)
                    _buildInboxView()
                  else
                    _buildPreferencesView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInboxView() {
    final filters = ['All', 'Unread', 'Workouts', 'Meals', 'Progress'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Filter Chips Row
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: filters.map((filter) {
              final isSelected = _selectedFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () => setState(() => _selectedFilter = filter),
                  borderRadius: BorderRadius.circular(20.0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? Colors.white : const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(20.0),
                      border: Border.all(
                        color:
                            isSelected ? Colors.white : const Color(0xFF383838),
                      ),
                    ),
                    child: Text(
                      filter,
                      style: GoogleFonts.outfit(
                        color: isSelected ? Colors.black : Colors.white,
                        fontSize: 12,
                        height: 18 / 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 24),

        // Today Section
        if (_todayItems.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 10.0),
            child: Text(
              'Today',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 12,
                height: 18 / 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: _cardDecoration(),
            child: Column(
              children: List.generate(_todayItems.length, (index) {
                final item = _todayItems[index];
                return _buildNotificationRow(
                  item: item,
                  whiteBadge: true,
                  showDivider: index < _todayItems.length - 1,
                  onDismiss: () {
                    setState(() {
                      _todayItems.removeAt(index);
                    });
                  },
                );
              }),
            ),
          ),
          const SizedBox(height: 24),
        ],

        // Earlier Section
        if (_earlierItems.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(left: 4.0, bottom: 10.0),
            child: Text(
              'Earlier',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 12,
                height: 18 / 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: _cardDecoration(),
            child: Column(
              children: List.generate(_earlierItems.length, (index) {
                final item = _earlierItems[index];
                return _buildNotificationRow(
                  item: item,
                  whiteBadge: false,
                  showDivider: index < _earlierItems.length - 1,
                  onDismiss: () {
                    setState(() {
                      _earlierItems.removeAt(index);
                    });
                  },
                );
              }),
            ),
          ),
          const SizedBox(height: 28),
        ],

        // Clear all button
        Center(
          child: TextButton(
            onPressed: () {
              setState(() {
                _todayItems.clear();
                _earlierItems.clear();
              });
            },
            child: Text(
              'Clear all',
              style: GoogleFonts.outfit(
                color: const Color(0xFFD4756F),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationRow({
    required Map<String, dynamic> item,
    required bool whiteBadge,
    required bool showDivider,
    required VoidCallback onDismiss,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 14.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Squircle Icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: whiteBadge ? Colors.white : Colors.black,
                  borderRadius: BorderRadius.circular(16.0),
                ),
                alignment: Alignment.center,
                child: AppIcon(
                  item['icon'] as IconData,
                  color: whiteBadge ? Colors.black : Colors.white,
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),

              // Middle Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            item['title'] as String,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              height: 24 / 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        if (item['pro'] == true) ...[
                          const SizedBox(width: 6),
                          const AppIcon(
                            Icons.workspace_premium_outlined,
                            color: Colors.white70,
                            size: 12,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      (item['body'] as String).replaceAll('\n', ' '),
                      style: GoogleFonts.outfit(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 14,
                        height: 20 / 14,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item['time'] as String,
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF8AA7C4),
                        fontSize: 12,
                        height: 18 / 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Right Dismiss + Unread Dot
              Column(
                children: [
                  GestureDetector(
                    onTap: onDismiss,
                    child: const AppIcon(
                      Icons.close_rounded,
                      color: Color(0xFFD4756F),
                      size: 15,
                    ),
                  ),
                  if (item['unread'] == true) ...[
                    const SizedBox(height: 16),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            color: Color(0xFF383838),
            height: 1,
            thickness: 1,
          ),
      ],
    );
  }

  Widget _buildPreferencesView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 10.0),
          child: Text(
            'General',
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 12,
              height: 18 / 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: _cardDecoration(),
          child: Column(
            children: [
              _buildPreferenceToggleRow(
                icon: Icons.notifications_none_rounded,
                title: 'Push notifications',
                value: _pushNotifications,
                onChanged: (v) => setState(() => _pushNotifications = v),
                showDivider: true,
              ),
              _buildPreferenceToggleRow(
                icon: Icons.nightlight_outlined,
                title: 'Quiet hours · 10 PM – 7 AM',
                value: _quietHours,
                onChanged: (v) => setState(() => _quietHours = v),
                showDivider: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 10.0),
          child: Text(
            'Categories',
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 12,
              height: 18 / 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: _cardDecoration(),
          child: Column(
            children: [
              _buildPreferenceToggleRow(
                icon: Icons.fitness_center_rounded,
                title: 'Workout reminders',
                subtitle: 'Check-ins, coach and challenges',
                value: _workoutReminders,
                onChanged: (v) => setState(() => _workoutReminders = v),
                showDivider: true,
              ),
              _buildPreferenceToggleRow(
                icon: Icons.restaurant_rounded,
                title: 'Meal reminders',
                subtitle: 'Breakfast, lunch and dinner logging',
                value: _mealReminders,
                onChanged: (v) => setState(() => _mealReminders = v),
                showDivider: true,
              ),
              _buildPreferenceToggleRow(
                icon: Icons.balance_rounded,
                title: 'Progress & weigh-ins',
                subtitle: 'Milestones and weekly weigh-ins',
                value: _progressWeighIns,
                onChanged: (v) => setState(() => _progressWeighIns = v),
                showDivider: true,
              ),
              _buildPreferenceToggleRow(
                icon: Icons.workspace_premium_outlined,
                title: 'Offers & updates',
                subtitle: 'New features and Pro offers',
                value: _offersUpdates,
                onChanged: (v) => setState(() => _offersUpdates = v),
                showDivider: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            'Choose which reminders you want to receive.',
            style: GoogleFonts.outfit(
              color: const Color(0xFF8AA7C4),
              fontSize: 12,
              height: 18 / 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPreferenceToggleRow({
    required IconData icon,
    required String title,
    String? subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool showDivider,
  }) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: subtitle == null ? 11 : 14),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: AppIcon(
                  icon,
                  color: Colors.black,
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        height: 20 / 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.75),
                          fontSize: 12,
                          height: 18 / 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Custom Pill Switch matching Figma 2219:21447
              GestureDetector(
                onTap: () => onChanged(!value),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 44,
                  height: 26,
                  padding: const EdgeInsets.all(3.0),
                  decoration: BoxDecoration(
                    color: value ? Colors.white : Colors.black,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  alignment:
                      value ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: value
                          ? const Color(0xFF222222)
                          : const Color(0xFFD4756F),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showDivider)
          const Divider(
            color: Color(0xFF383838),
            height: 1,
            thickness: 1,
          ),
      ],
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF222222),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: const Color(0xFF383838),
        width: 1.0,
      ),
    );
  }
}
