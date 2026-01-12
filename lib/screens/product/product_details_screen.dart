import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';
import '../home/home_screen.dart';

/// SIDE Product Details Screen
class ProductDetailsScreen extends StatefulWidget {
  final DealItem deal;

  const ProductDetailsScreen({super.key, required this.deal});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header with Logo and Back Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 48),
                  const SideLogo(size: 40, showText: true),
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_forward_ios,
                      color: SideColors.cream,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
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
                      // Navy Arc with Back Arrow
                      Stack(
                        children: [
                          CustomPaint(
                            painter: NavyArcPainter(),
                            size: const Size(double.infinity, 50),
                          ),
                          Positioned(
                            top: 10,
                            left: 20,
                            child: GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: SideColors.cream.withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_back,
                                  color: SideColors.cream,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Product Content
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // Product Image
                              Container(
                                height: 250,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: SideColors.inputBackground,
                                  borderRadius: BorderRadius.circular(20),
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
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(20),
                                      child: Image.network(
                                        widget.deal.image,
                                        width: double.infinity,
                                        height: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return const Center(
                                            child: Icon(
                                              Icons.image_not_supported,
                                              color: SideColors.accent,
                                              size: 60,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    // Discount Badge
                                    Positioned(
                                      top: 16,
                                      right: 16,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: SideColors.secondary,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              '${widget.deal.discount}%',
                                              style: const TextStyle(
                                                fontFamily: 'Cairo',
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                                color: SideColors.white,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            const Text(
                                              'خصم',
                                              style: TextStyle(
                                                fontFamily: 'Cairo',
                                                fontSize: 12,
                                                color: SideColors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 24),

                              // Product Title
                              Text(
                                widget.deal.title,
                                style: const TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: SideColors.primary,
                                ),
                                textDirection: TextDirection.rtl,
                              ),
                              const SizedBox(height: 12),

                              // Price Row
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Row(
                                  children: [
                                    Text(
                                      '${widget.deal.discountedPrice.toInt()} ر.س',
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: SideColors.secondary,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Text(
                                      '${widget.deal.originalPrice.toInt()}ر.س',
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 16,
                                        color: SideColors.accent,
                                        decoration: TextDecoration.lineThrough,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 20),

                              // Description
                              const Text(
                                'حلى السعر سماعات لاسلكية من النتجيل السماعات الإلكتروني- توركت الحسابات بني كام من السمتموس المصمة على باهع الاسلكية.',
                                style: TextStyle(
                                  fontFamily: 'Cairo',
                                  fontSize: 14,
                                  color: SideColors.accent,
                                  height: 1.6,
                                ),
                                textDirection: TextDirection.rtl,
                              ),
                              const SizedBox(height: 32),

                              // Action Buttons
                              SideButton(
                                text: 'الحصول على العرض',
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('تم الحصول على العرض!'),
                                      backgroundColor: SideColors.success,
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(height: 12),

                              // Share Button
                              SideButton(
                                text: 'مشاركة',
                                isOutlined: true,
                                icon: Icons.share,
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('تمت المشاركة'),
                                      backgroundColor: SideColors.secondary,
                                    ),
                                  );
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
}
