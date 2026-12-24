import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';
import '../history/providers/mission_history_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  String _selectedLanguage = 'EN';

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Log Out', style: TextStyle(color: MadarColors.navy, fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: MadarColors.textDisabled)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Reset mission history (clears user-created active request guard)
              ref.invalidate(missionHistoryProvider);
              // Navigate to login and clear stack
              context.go('/auth/login');
            },
            child: const Text('Log Out', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MadarColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Profile Header / Avatar
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: MadarColors.teal, width: 2),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/profile/default_avatar.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Edit profile image coming soon')),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        child: SvgPicture.asset(
                          'assets/icons/profile/edit_profile_icon.svg',
                          width: 32,
                          height: 32,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            
            // Name Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Text(
                'Deya Hamdan Albtoosh',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: MadarColors.navy,
                ),
              ),
            ),
            const SizedBox(height: 32),
            
            // Settings Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileRow(
                    context,
                    iconPath: 'assets/icons/profile/personal_info_icon.svg',
                    title: 'Personal Information',
                    onTap: () => context.push('/profile/personal-info'),
                  ),
                  _buildDivider(),
                  _buildLanguageRow(),
                  _buildDivider(),
                  _buildProfileRow(
                    context,
                    iconPath: 'assets/icons/profile/login_security_icon.svg',
                    title: 'Login & Security',
                    onTap: () => context.push('/profile/security'),
                  ),
                  _buildDivider(),
                  _buildProfileRow(
                    context,
                    iconPath: 'assets/icons/profile/support_icon.svg',
                    title: 'Support & Assistance',
                    onTap: () => context.push('/profile/support'),
                  ),
                  _buildDivider(),
                  _buildProfileRow(
                    context,
                    iconPath: 'assets/icons/profile/about_app_icon.svg',
                    title: 'About the App',
                    onTap: () => context.push('/profile/about'),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: _showLogoutDialog,
                    child: const Text(
                      'Log Out',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: MadarColors.navy,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(
    BuildContext context, {
    required String iconPath,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            SvgPicture.asset(
              iconPath,
              width: 20,
              height: 20,
              colorFilter: const ColorFilter.mode(MadarColors.navy, BlendMode.srcIn),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: MadarColors.navy,
                ),
              ),
            ),
            SvgPicture.asset(
              'assets/icons/profile/chevron_right_icon.svg',
              width: 14,
              height: 14,
              colorFilter: const ColorFilter.mode(Color(0xFF9CA3AF), BlendMode.srcIn),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/profile/language_icon.svg',
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(MadarColors.navy, BlendMode.srcIn),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Text(
              'Language',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: MadarColors.navy,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: MadarColors.teal),
            ),
            child: Row(
              children: [
                _buildLanguageToggle('AR'),
                _buildLanguageToggle('EN'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageToggle(String lang) {
    final isSelected = _selectedLanguage == lang;
    return GestureDetector(
      onTap: () => setState(() => _selectedLanguage = lang),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? MadarColors.teal : Colors.transparent,
          borderRadius: BorderRadius.circular(isSelected ? 6 : 0),
        ),
        child: Text(
          lang,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.white : MadarColors.teal,
          ),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1, color: Color(0xFFF3F4F6)),
    );
  }
}
