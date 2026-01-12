import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';

/// SIDE Settings Screen - App Configuration
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  String _selectedLanguage = 'العربية';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 48),
                  const Column(
                    children: [
                      Icon(
                        Icons.settings,
                        color: SideColors.secondary,
                        size: 32,
                      ),
                      SizedBox(height: 4),
                      Text(
                        'الإعدادات',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: SideColors.white,
                        ),
                      ),
                    ],
                  ),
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

            // Settings Content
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
                              child: const Icon(
                                Icons.arrow_back,
                                color: SideColors.cream,
                                size: 24,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Settings List
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              // Account Settings
                              _buildSettingsItem(
                                icon: Icons.person_outline,
                                title: 'الحساب',
                                trailing: const Icon(
                                  Icons.arrow_back_ios,
                                  color: SideColors.accent,
                                  size: 16,
                                ),
                                onTap: () {},
                              ),

                              // Notifications Toggle
                              _buildSettingsItem(
                                icon: Icons.notifications_outlined,
                                title: 'الإشعارات',
                                trailing: Switch(
                                  value: _notificationsEnabled,
                                  onChanged: (value) {
                                    setState(() {
                                      _notificationsEnabled = value;
                                    });
                                  },
                                  activeTrackColor: SideColors.secondary,
                                ),
                              ),

                              // Privacy
                              _buildSettingsItem(
                                icon: Icons.lock_outline,
                                title: 'الخصوصية',
                                trailing: const Icon(
                                  Icons.arrow_back_ios,
                                  color: SideColors.accent,
                                  size: 16,
                                ),
                                onTap: () {},
                              ),

                              // Language
                              _buildSettingsItem(
                                icon: Icons.language,
                                title: 'اللغة',
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _selectedLanguage,
                                      style: const TextStyle(
                                        fontFamily: 'Cairo',
                                        fontSize: 14,
                                        color: SideColors.accent,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.arrow_back_ios,
                                      color: SideColors.accent,
                                      size: 16,
                                    ),
                                  ],
                                ),
                                onTap: () {
                                  _showLanguageDialog();
                                },
                              ),

                              // Dark Mode Toggle
                              _buildSettingsItem(
                                icon: Icons.dark_mode_outlined,
                                title: 'المظهر',
                                trailing: Switch(
                                  value: _darkModeEnabled,
                                  onChanged: (value) {
                                    setState(() {
                                      _darkModeEnabled = value;
                                    });
                                  },
                                  activeTrackColor: SideColors.secondary,
                                ),
                              ),

                              // About
                              _buildSettingsItem(
                                icon: Icons.info_outline,
                                title: 'حول التطبيق',
                                trailing: const Icon(
                                  Icons.arrow_back_ios,
                                  color: SideColors.accent,
                                  size: 16,
                                ),
                                onTap: () {
                                  _showAboutDialog();
                                },
                              ),

                              const SizedBox(height: 24),

                              // Save Button
                              SideButton(
                                text: 'حفظ',
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('تم حفظ الإعدادات'),
                                      backgroundColor: SideColors.success,
                                    ),
                                  );
                                  Navigator.pop(context);
                                },
                              ),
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

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
              trailing,
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'اختر اللغة',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildLanguageOption('العربية'),
            _buildLanguageOption('English'),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(String language) {
    final isSelected = _selectedLanguage == language;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedLanguage = language;
        });
        Navigator.pop(context);
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? SideColors.secondary.withValues(alpha: 0.2)
              : SideColors.inputBackground,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: SideColors.secondary, width: 2)
              : null,
        ),
        child: Text(
          language,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: SideColors.primary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'حول التطبيق',
          style: TextStyle(
            fontFamily: 'Cairo',
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SideLogo(size: 60, showText: true, color: SideColors.primary),
            SizedBox(height: 16),
            Text(
              'الإصدار 1.0.0',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                color: SideColors.accent,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              'تطبيق SIDE للعروض والتخفيضات',
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 14,
                color: SideColors.primary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'إغلاق',
              style: TextStyle(
                fontFamily: 'Cairo',
                color: SideColors.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
