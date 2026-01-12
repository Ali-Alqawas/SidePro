import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';
import '../product/product_details_screen.dart';

/// SIDE Home Screen - Main Content Display (Full-Bleed Layout)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<CategoryItem> _categories = [
    CategoryItem(id: 'all', name: 'الكل', icon: Icons.apps),
    CategoryItem(id: 'fashion', name: 'الفيل', icon: Icons.shopping_bag_outlined),
    CategoryItem(id: 'university', name: 'قدية الجامبنق', icon: Icons.school_outlined),
    CategoryItem(id: 'accessories', name: 'الأساورات', icon: Icons.watch_outlined),
    CategoryItem(id: 'social', name: 'دوق التصالي', icon: Icons.forum_outlined),
    CategoryItem(id: 'personal', name: 'الشختصي', icon: Icons.person_outline),
  ];

  final List<DealItem> _trendingDeals = [
    DealItem(
      id: '1',
      title: 'ساعة كلاسيكية فاخرة',
      image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
      originalPrice: 799,
      discountedPrice: 399,
      discount: 50,
      isSpecialOffer: false,
    ),
    DealItem(
      id: '2',
      title: 'سماعات لاسلكية',
      image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
      originalPrice: 399,
      discountedPrice: 199,
      discount: 50,
      isSpecialOffer: true,
    ),
    DealItem(
      id: '3',
      title: 'حقيبة جلدية فاخرة',
      image: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400',
      originalPrice: 599,
      discountedPrice: 299,
      discount: 50,
      isSpecialOffer: false,
    ),
  ];

  String _selectedCategory = 'all';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Logo and Notification
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.notifications_outlined,
                      color: SideColors.secondary,
                      size: 28,
                    ),
                    onPressed: () {},
                  ),
                  const SideLogo(size: 40, showText: true),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            // Full-Bleed Content Area
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: SideColors.cream,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                  child: Column(
                    children: [
                      // Navy Arc
                      CustomPaint(
                        painter: NavyArcPainter(),
                        size: const Size(double.infinity, 50),
                      ),

                      // Content
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // Greeting
                              const Text(
                                'مرحباً، أحمد',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: SideColors.primary,
                                ),
                                textDirection: TextDirection.rtl,
                              ),
                              const SizedBox(height: 16),

                              // Search Bar
                              const SideSearchInput(
                                hint: 'اكتشف أحدث العروض',
                              ),
                              const SizedBox(height: 24),

                              // Categories
                              SizedBox(
                                height: 80,
                                child: Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: _categories.length,
                                    itemBuilder: (context, index) {
                                      final category = _categories[index];
                                      final isSelected =
                                          _selectedCategory == category.id;
                                      return _buildCategoryItem(
                                          category, isSelected);
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Trending Deals Section
                              const Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  'العروض الرائجة',
                                  style: TextStyle(
                                    fontFamily: 'Cairo',
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: SideColors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Deals List
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _trendingDeals.length,
                                itemBuilder: (context, index) {
                                  return _buildDealCard(_trendingDeals[index]);
                                },
                              ),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryItem(CategoryItem category, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = category.id;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(left: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: isSelected
                    ? SideColors.primary
                    : SideColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                category.icon,
                color: isSelected ? SideColors.cream : SideColors.primary,
                size: 24,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              category.name,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 10,
                color: isSelected ? SideColors.primary : SideColors.accent,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDealCard(DealItem deal) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(deal: deal),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        height: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: NetworkImage(deal.image),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: SideColors.lightShadow,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    SideColors.primary.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            
            // Discount Badge
            Positioned(
              top: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: deal.isSpecialOffer
                      ? SideColors.secondary
                      : SideColors.secondary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  deal.isSpecialOffer ? 'عرض خاص' : 'خصم ${deal.discount}%',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: SideColors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Category item model
class CategoryItem {
  final String id;
  final String name;
  final IconData icon;

  CategoryItem({
    required this.id,
    required this.name,
    required this.icon,
  });
}

/// Deal item model
class DealItem {
  final String id;
  final String title;
  final String image;
  final double originalPrice;
  final double discountedPrice;
  final int discount;
  final bool isSpecialOffer;

  DealItem({
    required this.id,
    required this.title,
    required this.image,
    required this.originalPrice,
    required this.discountedPrice,
    required this.discount,
    this.isSpecialOffer = false,
  });
}
