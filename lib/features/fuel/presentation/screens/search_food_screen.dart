import '../../../../core/widgets/app_icon.dart';
import '../../../../core/widgets/figma_back_bar.dart';
import '../../../../core/widgets/app_safe_area.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Matches Figma "Assessment" (Search Food - node 2219:16455) 1:1.
class SearchFoodScreen extends StatefulWidget {
  const SearchFoodScreen({super.key});

  @override
  State<SearchFoodScreen> createState() => _SearchFoodScreenState();
}

class _SearchFoodScreenState extends State<SearchFoodScreen> {
  final TextEditingController _searchController = TextEditingController();

  static const List<Map<String, String>> _popularFoods = [
    {
      'name': 'Plain White Rice',
      'kcal': '206 kcal',
      'macros': 'Carbs 45g · Fat 0g · Protein 4g',
    },
    {
      'name': 'Rice Flakes (soaked)',
      'kcal': '160 kcal',
      'macros': 'Carbs 35g · Fat 1g · Protein 3g',
    },
    {
      'name': 'Puffed Rice (Muri)',
      'kcal': '60 kcal',
      'macros': 'Carbs 14g · Fat 0g · Protein 1g',
    },
    {
      'name': 'Paneer Rice Bowl',
      'kcal': '232 kcal',
      'macros': 'Carbs 33g · Fat 6g · Protein 11g',
    },
    {
      'name': 'Panta Ilish',
      'kcal': '375 kcal',
      'macros': 'Carbs 22g · Fat 18g · Protein 30g',
    },
    {
      'name': 'Grilled Chicken Bre...',
      'kcal': '284 kcal',
      'macros': 'Carbs 0g · Fat 6g · Protein 53g',
    },
    {
      'name': 'Boiled Egg',
      'kcal': '78 kcal',
      'macros': 'Carbs 1g · Fat 5g · Protein 6g',
    },
    {
      'name': 'Oats with Milk',
      'kcal': '250 kcal',
      'macros': 'Carbs 38g · Fat 6g · Protein 11g',
    },
    {
      'name': 'Banana',
      'kcal': '105 kcal',
      'macros': 'Carbs 27g · Fat 0g · Protein 1g',
    },
    {
      'name': 'Dal (Lentils)',
      'kcal': '198 kcal',
      'macros': 'Carbs 30g · Fat 3g · Protein 13g',
    },
    {
      'name': 'Chicken Biryani',
      'kcal': '490 kcal',
      'macros': 'Carbs 58g · Fat 17g · Protein 26g',
    },
    {
      'name': 'Greek Yogurt',
      'kcal': '130 kcal',
      'macros': 'Carbs 9g · Fat 4g · Protein 15g',
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final items = _popularFoods.where((f) {
      if (query.isEmpty) return true;
      return f['name']!.toLowerCase().contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: Colors.black,
      body: AppSafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(figmaHorizontalInset(context), 0,
              figmaHorizontalInset(context), 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              const FigmaBackBar(fallback: '/fuel'),
              const SizedBox(height: 12),

              // Title
              const Text(
                'Search Food',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed_700',
                  fontSize: 20,
                  height: 1.3,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: 0,
                ),
              ),
              const SizedBox(height: 14),

              // Search Bar
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const AppIcon(
                      Icons.search,
                      color: Color(0xFFB0B0B0),
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        onChanged: (_) => setState(() {}),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Search food',
                          hintStyle: TextStyle(
                            color: Color(0xFFB0B0B0),
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Text(
                query.isEmpty ? 'Popular' : 'Search results',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 0),

              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('No matching foods. Try another search.'),
                ),

              // Food Items List
              ...items.map((food) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF222222),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const AppIcon(
                            Icons.local_fire_department_outlined,
                            color: Colors.black,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      food['name']!,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Flexible(
                                      child: Text(
                                    food['kcal']!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  )),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                food['macros']!,
                                style: const TextStyle(
                                  color: Color(0xFFD0D0D0),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => context.canPop()
                              ? context.pop()
                              : context.go('/fuel'),
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: const BoxDecoration(
                              color: Color(0xFF0A0A0A),
                              shape: BoxShape.circle,
                            ),
                            child: const AppIcon(
                              Icons.add,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
