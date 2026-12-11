import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/figma_icon.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/widgets/app_top_header.dart';
import '../../../../core/widgets/sneaker_outline_painter.dart';

/// Matches Figma Train screens:
/// - `2219:19647` (Workouts tab)
/// - `2219:19803` (Log tab)
/// - `2219:19911` (Challenges tab — Active challenge)
/// - `2281:2071` (Challenges tab — 7 Day Streak completed celebration)
class TrainScreen extends ConsumerStatefulWidget {
  const TrainScreen({super.key});

  @override
  ConsumerState<TrainScreen> createState() => _TrainScreenState();
}

class _TrainScreenState extends ConsumerState<TrainScreen> {
  // 0 = Workouts, 1 = Log, 2 = Challenges
  int _selectedSection = 0;
  bool _isFemaleVoice = true;

  // Workouts tab filters
  String _selectedCategory = 'All';
  String _selectedDifficulty = 'Any';
  final _moveSearchController = TextEditingController();

  // Log tab filters
  String _selectedLogFilter = 'All';
  int _selectedSelfRecordTab = 0;

  // Challenges tab state (toggles between `2219:19911` and `2281:2071`)
  bool _challengeCompletedStreak = false;

  static const List<Map<String, String>> _moves = [
    {
      'title': 'Barbell Back Squat & Pulse',
      'category': 'Strength',
      'difficulty': 'Intense',
      'subtitle': '3×10 · Intense · ~144 kcal',
      'img': 'assets/images/figma/img_9906fb94de60.png',
    },
    {
      'title': 'Explosive Tempo Push-Ups',
      'category': 'Strength',
      'difficulty': 'Moderate',
      'subtitle': '3×12 · Moderate · ~108 kcal',
      'img': 'assets/images/figma/img_c2a096977631.png',
    },
    {
      'title': 'High-Cadence Rope & Boxer Step',
      'category': 'HIIT',
      'difficulty': 'Intense',
      'subtitle': '4×20 · Intense · ~248 kcal',
      'img': 'assets/images/figma/img_5a4b304e10d0.png',
    },
    {
      'title': 'Renegade Core Row & Hold',
      'category': 'Core',
      'difficulty': 'Moderate',
      'subtitle': '3×10 · Moderate · ~120 kcal',
      'img': 'assets/images/figma/img_4ed9b797cba0.png',
    },
    {
      'title': 'Thoracic & Hip Recovery Flow',
      'category': 'Recovery',
      'difficulty': 'Beginner',
      'subtitle': '2×8 · Beginner · ~44 kcal',
      'img': 'assets/images/figma/img_e039f934bd45.png',
    },
  ];

  @override
  void dispose() {
    _moveSearchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        bottom: false,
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
                  // 1. Top Header ("Tuesday, June 10" / "Train" + 🔔 + 👑 Pro)
                  const AppTopHeader(
                    dateText: 'Tuesday, June 10',
                    title: 'Train',
                    bellBeforePro: true,
                  ),
                  const SizedBox(height: 48),

                  // 2. Voice Orb + Audio Wave Button + [ female | male ] Toggle
                  Row(children: [
                    GestureDetector(
                        onTap: () => context.push('/train/ai-setup'),
                        child: Container(
                            width: 44,
                            height: 44,
                            padding: const EdgeInsets.all(3),
                            child: Container(
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: RadialGradient(
                                        center: Alignment(-.3, -.4),
                                        radius: .95,
                                        colors: [
                                          Colors.white,
                                          Color(0xFFD0D0D5),
                                          Color(0xFFA1A1AA),
                                          Color(0xFF18181B)
                                        ],
                                        stops: [
                                          0,
                                          .175,
                                          .35,
                                          .75
                                        ]))))),
                    const SizedBox(width: 12),
                    GestureDetector(
                        onTap: () => context.push('/train/locked'),
                        child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: const Color(0xFFD9D9D9),
                                    width: 1.1)),
                            child:
                                const Center(child: FigmaIcon('audio_lines')))),
                    const SizedBox(width: 8),
                    Expanded(
                        child: Align(
                            alignment: Alignment.centerRight,
                            child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Container(
                                    height: 36,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                        color: const Color(0xFF222222),
                                        borderRadius: BorderRadius.circular(50),
                                        border: Border.all(
                                            color: const Color(0x408D8D8D))),
                                    child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          for (final female in [true, false])
                                            GestureDetector(
                                                onTap: () => setState(() =>
                                                    _isFemaleVoice = female),
                                                child: Container(
                                                    alignment: Alignment.center,
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 12),
                                                    decoration: BoxDecoration(
                                                        color: _isFemaleVoice == female
                                                            ? Colors.white
                                                            : Colors
                                                                .transparent,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                                50)),
                                                    child: Text(female ? 'female' : 'male',
                                                        style: GoogleFonts.outfit(
                                                            fontSize: 12,
                                                            height: 1.5,
                                                            color: _isFemaleVoice == female
                                                                ? Colors.black
                                                                : Colors.white)))),
                                        ]))))),
                  ]),
                  const SizedBox(height: 12),

                  // 3. Section Switcher: [ Workouts | Log | Challenges ]
                  Container(
                    height: 46,
                    padding: const EdgeInsets.all(4.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(25.0),
                      border: Border.all(color: const Color(0xFF383838)),
                    ),
                    child: Row(
                      children: [
                        _buildSectionTab(0, 'Workouts'),
                        _buildSectionTab(1, 'Log'),
                        _buildSectionTab(2, 'Challenges'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 4. Section Body
                  if (_selectedSection == 0)
                    _buildWorkoutsTab()
                  else if (_selectedSection == 1)
                    _buildLogTab()
                  else
                    _buildChallengesTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTab(int index, String label) {
    final isSelected = _selectedSection == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedSection = index),
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(22.0),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.outfit(
              color: isSelected ? Colors.black : Colors.white,
              fontSize: 12,
              height: 1.5,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  /// Tab 1: Workouts (`2219:19647`)
  Widget _buildWorkoutsTab() {
    final query = _moveSearchController.text.trim().toLowerCase();
    final matchingMoves = _moves.where((move) {
      final category = _selectedCategory;
      final matchesCategory = category == 'All' ||
          move['category'] == category ||
          (category == 'Full Body' &&
              (move['category'] == 'Strength' || move['category'] == 'HIIT'));
      return matchesCategory &&
          (_selectedDifficulty == 'Any' ||
              move['difficulty'] == _selectedDifficulty) &&
          move['title']!.toLowerCase().contains(query);
    }).toList();
    final categories = [
      'All',
      'Full Body',
      'Strength',
      'Core',
      'HIIT',
      'Recovery',
    ];
    final difficulties = [
      {'label': 'Any', 'lit': 3, 'allGrey': true},
      {'label': 'Beginner', 'lit': 1, 'allGrey': false},
      {'label': 'Moderate', 'lit': 2, 'allGrey': false},
      {'label': 'Intense', 'lit': 3, 'allGrey': false},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Featured "AI pick for today" Card
        InkWell(
          onTap: () => context.push('/train/detail'),
          borderRadius: BorderRadius.circular(22.0),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: _cardDecoration(),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.asset(
                    'assets/images/figma/img_9906fb94de60.png',
                    width: 96,
                    height: 76,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 96,
                      height: 76,
                      color: const Color(0xFF2A2D2C),
                      child: const AppIcon(
                        Icons.fitness_center_rounded,
                        color: Colors.white54,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI pick for today',
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12,
                          height: 1.5,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        'Barbell Back Squat & Pulse',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          height: 20 / 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '3 sets × 10 reps • rest 60s • ~144 kcal',
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Search moves Input
        Container(
          height: 42,
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          decoration: BoxDecoration(
            color: const Color(0xFF222222),
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(color: const Color(0xFF383838)),
          ),
          child: Row(
            children: [
              AppIcon(
                Icons.search_rounded,
                color: Colors.white.withValues(alpha: 0.7),
                size: 16,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _moveSearchController,
                  onChanged: (_) => setState(() {}),
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 14,
                    height: 20 / 14,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                    border: InputBorder.none,
                    hintText: 'Search moves',
                    hintStyle: GoogleFonts.outfit(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontSize: 14,
                      height: 20 / 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Category Header & Horizontal Text Tabs
        Text(
          'Category',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 16,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: categories.map((cat) {
              final isSelected = _selectedCategory == cat;
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedCategory = cat),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cat,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          height: 20 / 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        height: 1,
                        width: isSelected ? 18 : 0,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),

        // Difficulty Header & 4-Option Bar
        Text(
          'Difficulty',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 14,
            height: 20 / 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFF222222),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF383838)),
          ),
          child: Row(
            children: difficulties.map((diff) {
              final label = diff['label'] as String;
              final lit = diff['lit'] as int;
              final isSelected = _selectedDifficulty == label;
              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedDifficulty = label),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(3, (i) {
                            final activeBar = i < lit;
                            Color barColor;
                            if (isSelected) {
                              barColor = activeBar
                                  ? const Color(0x66000000)
                                  : const Color(0xFFD5D9D8);
                            } else {
                              barColor = activeBar
                                  ? const Color(0xFFD9D9D9)
                                  : const Color(0x33D9D9D9);
                            }
                            return Container(
                              width: 8,
                              height: 4,
                              margin: const EdgeInsets.symmetric(horizontal: 1),
                              decoration: BoxDecoration(
                                color: barColor,
                                borderRadius: BorderRadius.circular(2.0),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          label,
                          style: GoogleFonts.outfit(
                            color: isSelected ? Colors.black : Colors.white,
                            fontSize: 12,
                            height: 1.5,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),

        if (matchingMoves.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('No matching moves. Try another search or filter.'),
          ),
        ...matchingMoves.map((move) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: InkWell(
              onTap: () => context.push('/train/detail'),
              borderRadius: BorderRadius.circular(12.0),
              child: Container(
                padding: const EdgeInsets.all(12.0),
                decoration: _cardDecoration(radius: 12),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Image.asset(
                        move['img']!,
                        width: 64,
                        height: 64,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 64,
                          height: 64,
                          color: const Color(0xFF2B2E2D),
                          child: const AppIcon(
                            Icons.fitness_center_rounded,
                            color: Colors.white54,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            move['title']!,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              height: 1.5,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Text(
                            move['subtitle']!,
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 12,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const AppIcon(
                      Icons.chevron_right_rounded,
                      color: Colors.white70,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  /// Tab 2: Log (`2219:19803`)
  Widget _buildLogTab() {
    final logFilters = ['All', 'AI Camera Form', 'Timer Countdown', 'Manual'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. 144 kcal Weekly Bar Chart Card
        _buildWeeklyBurnChartCard(
          title: '144 kcal',
          subtitle: 'burned on Thursday · goal 240 kcal',
        ),
        const SizedBox(height: 18),

        // 2. Filter Row (All, AI Camera Form, Timer Countdown, Manual)
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: logFilters.map((filter) {
              final isSelected = _selectedLogFilter == filter;
              return Padding(
                padding: const EdgeInsets.only(right: 10.0),
                child: GestureDetector(
                  onTap: () {
                    setState(() => _selectedLogFilter = filter);
                    if (filter == 'Manual') {
                      context.push('/train/active-coach?phase=8');
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18.0,
                      vertical: 10.0,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white : Colors.transparent,
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Text(
                      filter,
                      style: GoogleFonts.outfit(
                        color: isSelected ? Colors.black : Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),

        // 3. Day Header ("Thursday" | "1 workout · 30 reps · 12 min")
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.spaceBetween,
          children: [
            Text(
              'Thursday',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '1 workout · 30 reps · 12 min',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // 4. Logged Workout Card
        InkWell(
          onTap: () => context.push('/train/active-coach?phase=8'),
          borderRadius: BorderRadius.circular(18.0),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            decoration: _cardDecoration(),
            child: Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9),
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  alignment: Alignment.center,
                  child: const AppIcon(
                    Icons.videocam_outlined,
                    color: Colors.black,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Barbell Back Squat & Pulse',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '3×10 · 12 min · Today, 07:45 AM',
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '144',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'kcal · 96%',
                      style: GoogleFonts.outfit(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),

        // 5. Self records Header
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.spaceBetween,
          children: [
            Text(
              'Self records',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              '30 lifts · 12 min',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Workout 1 | Workout 2 | Workout 3 tabs
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.spaceBetween,
          children: List.generate(3, (index) {
            final isSelected = _selectedSelfRecordTab == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedSelfRecordTab = index),
              child: Text(
                'Workout ${index + 1}',
                style: GoogleFonts.outfit(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontSize: 13.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),

        // 6. Exercise progress number Card
        _buildWeeklyBurnChartCard(
          title: 'Exercise progress number',
          subtitle: 'burned on Thursday · goal 240 kcal',
        ),
      ],
    );
  }

  Widget _buildWeeklyBurnChartCard({
    required String title,
    required String subtitle,
  }) {
    final days = ['F', 'S', 'S', 'M', 'T', 'W', 'T'];
    final heights = [3.0, 3.0, 3.0, 3.0, 28.0, 66.0, 88.0];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.65),
              fontSize: 13.5,
            ),
          ),
          const SizedBox(height: 26),
          SizedBox(
            height: 140,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(7, (i) {
                final isLast = i == 6;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i < 6 ? 8.0 : 0.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: double.infinity,
                          height: heights[i],
                          decoration: BoxDecoration(
                            color:
                                isLast ? Colors.white : const Color(0xFFD5D9D8),
                            borderRadius: BorderRadius.circular(6.0),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          days[i],
                          style: GoogleFonts.outfit(
                            color: isLast ? Colors.white : Colors.white60,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  /// Tab 3: Challenges (`2219:19911` & `2281:2071`)
  Widget _buildChallengesTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // White Pill: "✦ Challenge ot the day"
        GestureDetector(
          onTap: () {
            setState(() {
              _challengeCompletedStreak = !_challengeCompletedStreak;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 9.0,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIcon(
                  Icons.auto_awesome_outlined,
                  color: Colors.black,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Flexible(
                    child: Text(
                  'Challenge of the day',
                  style: GoogleFonts.outfit(
                    color: Colors.black,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                )),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        // BMR / Allergies / Medical summary card
        InkWell(
          onTap: () => context.push('/train/ai-setup'),
          borderRadius: BorderRadius.circular(18.0),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18.0),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lose weight · 1600 kcal BMR',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Allergies: none',
                  style: GoogleFonts.outfit(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Medical: none',
                  style: GoogleFonts.outfit(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontSize: 13.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        if (!_challengeCompletedStreak) ...[
          // Active Challenge Card (`2219:19911`)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: _cardDecoration(),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'assets/images/figma/img_5a4b304e10d0.png',
                    width: 68,
                    height: 68,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 68,
                      height: 68,
                      color: const Color(0xFF2B2E2D),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Burn',
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '20 reps · Renegade C...',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Burn ~128 kcal',
                        style: GoogleFonts.outfit(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() => _challengeCompletedStreak = true);
                  },
                  child: Text(
                    'Start',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          // Completed 7-Day Streak Celebration View (`2281:2071`)
          _buildCompletedStreakCelebration(),
        ],

        const SizedBox(height: 22),
        Center(
          child: Text(
            'Keep going buddy, you are doing great',
            style: GoogleFonts.outfit(
              color: const Color(0xFF86B89A),
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  /// Frame `2281:2071` (7 Day Streak celebration + Completed summary + Tomorrow's challenge)
  Widget _buildCompletedStreakCelebration() {
    return Column(
      children: [
        // Next badge: 10-Day Streak card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18.0),
          decoration: _cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  Text(
                    'Next badge: 10-Day Streak',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '3 days to go',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF86B89A),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: List.generate(10, (i) {
                  final isDone = i < 7;
                  final isTomorrow = i == 7;
                  return Expanded(
                    child: Container(
                      height: 8,
                      margin: EdgeInsets.only(right: i < 9 ? 5.0 : 0.0),
                      decoration: BoxDecoration(
                        color: isDone
                            ? const Color(0xFFD9D9D9)
                            : isTomorrow
                                ? const Color(0xFF394D40)
                                : const Color(0xFF383838),
                        borderRadius: BorderRadius.circular(4.0),
                        border: isTomorrow
                            ? Border.all(color: const Color(0xFF86B89A))
                            : null,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 10),
              Text(
                "Don't break the chain. Tomorrow is day 8.",
                style: GoogleFonts.outfit(
                  color: const Color(0xFF8AA7C4),
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Glowing 7-Day Streak Circle with Confetti dots
        SizedBox(
          height: 150,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 132,
                height: 132,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF1F170E),
                  border: Border.all(
                    color: const Color(0xFFEC9A29),
                    width: 3.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFEC9A29).withValues(alpha: 0.35),
                      blurRadius: 28,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppIcon(
                      Icons.local_fire_department_rounded,
                      color: Color(0xFFEC9A29),
                      size: 38,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '7',
                      style: GoogleFonts.barlowCondensed(
                        color: const Color(0xFFF6D397),
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // "✓ Today's challenge done" green pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 7.0),
          decoration: BoxDecoration(
            color: const Color(0xFF75AC86),
            borderRadius: BorderRadius.circular(18.0),
          ),
          child: Text(
            "✓  Today's challenge done",
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 12),

        Text(
          '7 Day Streak!',
          style: GoogleFonts.barlowCondensed(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'You showed up every day this week, Papa Bear.',
          style: GoogleFonts.outfit(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 22),

        // Completed Challenge Detail Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20.0),
          decoration: _cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    margin: const EdgeInsets.only(top: 14.0),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const AppIcon(
                      Icons.check_rounded,
                      color: Colors.black,
                      size: 16,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'You completed',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '20 reps',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Renegade Core Row & Hold',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reps',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF86B89A),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '20 / 20',
                          style: GoogleFonts.barlowCondensed(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 44,
                    color: const Color(0xFF383838),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Burned',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFD4756F),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '42 kcal',
                          style: GoogleFonts.barlowCondensed(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              Text(
                'What this does for your body',
                style: GoogleFonts.outfit(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 14),
              _buildBenefitRow(
                icon: Icons.accessibility_new_rounded,
                iconBg: const Color(0xFF33291A),
                iconColor: const Color(0xFFD4A95B),
                title: 'Rock-solid core',
                body:
                    'Resisting the twist trains deep abs that protect your lower back.',
              ),
              const SizedBox(height: 14),
              _buildBenefitRow(
                icon: Icons.fitness_center_rounded,
                iconBg: const Color(0xFF1A2D33),
                iconColor: const Color(0xFF8AA7C4),
                title: 'Stronger back & arms',
                body:
                    'Each row builds lats and biceps for easier lifting and pulling.',
              ),
              const SizedBox(height: 14),
              _buildBenefitRow(
                icon: Icons.verified_user_outlined,
                iconBg: const Color(0xFF262235),
                iconColor: const Color(0xFFA799D6),
                title: 'Healthier shoulders & posture',
                body:
                    'The hold steadies your shoulders so you sit and stand taller.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Tomorrow's challenge card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18.0),
          decoration: _cardDecoration(),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    alignment: Alignment.center,
                    child: const AppIcon(
                      Icons.fitness_center_rounded,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Tomorrow's challenge",
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '15 reps',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Bulgarian Split Squat',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Legs & glutes · Intermediate',
                          style: GoogleFonts.outfit(
                            color: Colors.white.withValues(alpha: 0.75),
                            fontSize: 12.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 5.0,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF282B2A),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const AppIcon(
                          Icons.lock_outline_rounded,
                          color: Colors.white70,
                          size: 13,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '12h 02m',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppIcon(
                      Icons.notifications_none_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                        child: Text(
                      'Remind me at 7:00 AM',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                      ),
                    )),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBenefitRow({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String body,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: iconBg,
            borderRadius: BorderRadius.circular(10.0),
          ),
          alignment: Alignment.center,
          child: AppIcon(
            icon,
            color: iconColor,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                body,
                style: GoogleFonts.outfit(
                  color: Colors.white.withValues(alpha: 0.78),
                  fontSize: 13,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  BoxDecoration _cardDecoration({double radius = 20}) {
    return BoxDecoration(
      color: const Color(0xFF222222),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: const Color(0xFF383838),
        width: 1.0,
      ),
    );
  }
}
