import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';
import '../home/main_navigation.dart';

/// SIDE Interests Selection Screen
class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final Set<String> _selectedInterests = {};

  final List<InterestCategory> _interests = [
    InterestCategory(id: 'fashion', name: 'أزياء', icon: Icons.checkroom),
    InterestCategory(id: 'electronics', name: 'إلكترونيات', icon: Icons.devices),
    InterestCategory(id: 'travel', name: 'سفر', icon: Icons.flight),
    InterestCategory(id: 'restaurants', name: 'مطاعم', icon: Icons.restaurant),
    InterestCategory(id: 'beauty', name: 'جمال', icon: Icons.spa),
    InterestCategory(id: 'sports', name: 'رياضة', icon: Icons.sports_basketball),
  ];

  void _toggleInterest(String id) {
    setState(() {
      if (_selectedInterests.contains(id)) {
        _selectedInterests.remove(id);
      } else {
        _selectedInterests.add(id);
      }
    });
  }

  void _handleContinue() {
    // Navigate to home
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigation()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Logo
            const SideHeader(),

            const SizedBox(height: 10),

            // Interests Card
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: SideCard(
                  showArc: true,
                  headerWidget: Container(
                    margin: const EdgeInsets.only(top: 50),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: SideColors.secondary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: SideColors.shadowColor,
                                blurRadius: 10,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.favorite,
                            size: 20,
                            color: SideColors.cream,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(
                          Icons.star,
                          size: 16,
                          color: SideColors.secondary,
                        ),
                      ],
                    ),
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 8),
                      // Title
                      const Text(
                        'اختر اهتماماتك',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: SideColors.primary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Description
                      const Text(
                        'حدد الفئات التي تهمك لتخصيص تجربتك',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14,
                          color: SideColors.accent,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),

                      // Interests Grid
                      Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 2.5,
                          ),
                          itemCount: _interests.length,
                          itemBuilder: (context, index) {
                            final interest = _interests[index];
                            final isSelected =
                                _selectedInterests.contains(interest.id);
                            return _buildInterestChip(interest, isSelected);
                          },
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Continue Button
                      SideButton(
                        text: 'متابعة',
                        onPressed: _handleContinue,
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInterestChip(InterestCategory interest, bool isSelected) {
    return GestureDetector(
      onTap: () => _toggleInterest(interest.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: isSelected ? SideColors.secondary : SideColors.transparent,
          border: Border.all(
            color: isSelected ? SideColors.secondary : SideColors.primary,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              interest.name,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isSelected ? SideColors.white : SideColors.primary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Interest category model
class InterestCategory {
  final String id;
  final String name;
  final IconData icon;

  InterestCategory({
    required this.id,
    required this.name,
    required this.icon,
  });
}
