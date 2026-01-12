import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';
import '../home/home_screen.dart';
import '../product/product_details_screen.dart';

/// SIDE Favorites Screen - Saved Deals (Full-Bleed Layout)
class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final List<DealItem> _favoriteDeals = [
    DealItem(
      id: '1',
      title: 'ساعة كلاسيكية',
      image: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400',
      originalPrice: 799,
      discountedPrice: 559,
      discount: 30,
    ),
    DealItem(
      id: '2',
      title: 'حقيبة جلدية فاخرة',
      image: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=400',
      originalPrice: 599,
      discountedPrice: 299,
      discount: 50,
    ),
    DealItem(
      id: '3',
      title: 'سماعات لاسلكية',
      image: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400',
      originalPrice: 399,
      discountedPrice: 199,
      discount: 50,
    ),
  ];

  void _removeFavorite(String id) {
    setState(() {
      _favoriteDeals.removeWhere((deal) => deal.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Logo
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  SideLogo(size: 40, showText: true),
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
                      // Navy Arc with Heart Icon
                      Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          CustomPaint(
                            painter: NavyArcPainter(),
                            size: const Size(double.infinity, 50),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Icon(
                              Icons.favorite,
                              color: SideColors.secondary,
                              size: 28,
                            ),
                          ),
                        ],
                      ),

                      // Title
                      const SizedBox(height: 8),
                      const Text(
                        'المفضلة',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: SideColors.primary,
                        ),
                      ),
                      const Text(
                        'عروضك المحفوظة',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14,
                          color: SideColors.accent,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Favorites Grid
                      Expanded(
                        child: _favoriteDeals.isEmpty
                            ? _buildEmptyState()
                            : Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 16),
                                child: GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 0.75,
                                  ),
                                  itemCount: _favoriteDeals.length,
                                  itemBuilder: (context, index) {
                                    return _buildFavoriteCard(
                                        _favoriteDeals[index]);
                                  },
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

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: SideColors.primary.withValues(alpha: 0.3),
          ),
          const SizedBox(height: 16),
          const Text(
            'لا توجد عروض محفوظة',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 18,
              color: SideColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'ابدأ بإضافة عروضك المفضلة',
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 14,
              color: SideColors.accent,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteCard(DealItem deal) {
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
        decoration: BoxDecoration(
          color: SideColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: SideColors.lightShadow,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Image with Discount Badge
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.network(
                      deal.image,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: SideColors.inputBackground,
                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              color: SideColors.accent,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  // Discount Badge
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: SideColors.secondary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'خصم ${deal.discount}%',
                        style: const TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: SideColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Info
            Expanded(
              flex: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      deal.title,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: SideColors.primary,
                      ),
                      textDirection: TextDirection.rtl,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Favorite Button
                        GestureDetector(
                          onTap: () => _removeFavorite(deal.id),
                          child: const Icon(
                            Icons.favorite,
                            color: SideColors.secondary,
                            size: 20,
                          ),
                        ),
                        // Price
                        Text(
                          '${deal.discountedPrice.toInt()} ر.س',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: SideColors.secondary,
                          ),
                        ),
                      ],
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
