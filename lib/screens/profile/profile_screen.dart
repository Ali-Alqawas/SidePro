import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';
import '../settings/settings_screen.dart';
import '../auth/login_screen.dart';

/// SIDE Profile Screen - User Account Management
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header Space
            const SizedBox(height: 20),

            // Profile Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: SideColors.cream,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: SideColors.shadowColor,
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.person,
                size: 40,
                color: SideColors.secondary,
              ),
            ),

            const SizedBox(height: 20),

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

                      // Profile Info
                      const SizedBox(height: 16),
                      const Text(
                        'الملف الشخصي',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: SideColors.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'أحمد محمد',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: SideColors.primary,
                        ),
                      ),
                      const Text(
                        'ahmed@email.com',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 14,
                          color: SideColors.accent,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Menu Items
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              _buildMenuItem(
                                context,
                                icon: Icons.edit_outlined,
                                title: 'تعديل الملف',
                                onTap: () {},
                              ),
                              _buildMenuItem(
                                context,
                                icon: Icons.settings_outlined,
                                title: 'الإعدادات',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const SettingsScreen(),
                                    ),
                                  );
                                },
                              ),
                              _buildMenuItem(
                                context,
                                icon: Icons.notifications_outlined,
                                title: 'الإشعارات',
                                onTap: () {},
                              ),
                              _buildMenuItem(
                                context,
                                icon: Icons.help_outline,
                                title: 'المساعدة',
                                onTap: () {},
                              ),
                              const SizedBox(height: 24),

                              // Logout Button
                              _buildLogoutButton(context),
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

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: SideColors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: SideColors.lightShadow,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            children: [
              Icon(
                icon,
                color: SideColors.secondary,
                size: 24,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: SideColors.primary,
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_back_ios,
                color: SideColors.accent,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text(
              'تسجيل الخروج',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            content: const Text(
              'هل أنت متأكد من تسجيل الخروج؟',
              style: TextStyle(fontFamily: 'Cairo'),
              textAlign: TextAlign.center,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'إلغاء',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: SideColors.accent,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: SideColors.error,
                ),
                child: const Text(
                  'تسجيل الخروج',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: SideColors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: SideColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: SideColors.error.withValues(alpha: 0.5),
            width: 1,
          ),
        ),
        child: const Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.logout,
                color: SideColors.error,
                size: 24,
              ),
              SizedBox(width: 8),
              Text(
                'تسجيل الخروج',
                style: TextStyle(
                  fontFamily: 'Cairo',
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: SideColors.error,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
