import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MadarColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'About Madar',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: MadarColors.navy,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Decorative shapes
          Positioned(
            top: -20,
            left: -80,
            child: Image.asset(
              'assets/images/profile/about_bg_shape_top.png',
              width: 250,
              errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
            ),
          ),
          Positioned(
            bottom: -50,
            right: -50,
            child: Image.asset(
              'assets/images/profile/about_bg_shape_bottom.png',
              width: 300,
              errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
            ),
          ),
          
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(24),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionTitle('About Madar :'),
                      _buildSectionBody(
                        'Madar is a platform that connects individuals, businesses, and institutions with licensed drone service providers. Our mission is to make drone services accessible, safe, and fully compliant with regulations. Through Madar, users can request professional drone services such as aerial photography, inspection, agricultural spraying, mapping, and custom missions - all operated by certified drone operators.',
                      ),
                      
                      _buildSectionTitle('Our Vision :'),
                      _buildSectionBody(
                        'To build a trusted national platform that enables the safe and efficient use of drone technology while supporting innovation and economic growth.',
                      ),
                      
                      _buildSectionTitle('Our Mission :'),
                      _buildSectionBody(
                        'To simplify access to professional drone services while ensuring safety, regulatory compliance, and high-quality results for individuals and organizations.',
                      ),
                      
                      _buildSectionTitle('Our Values :'),
                      _buildBulletPoint('Safety First:', 'All drone operations are conducted by certified operators following aviation regulations.'),
                      _buildBulletPoint('Trust & Transparency:', 'We build trust through reliable services, clear processes, and secure payments.'),
                      _buildBulletPoint('Innovation:', 'We leverage modern drone technology to provide efficient and intelligent solutions.'),
                      _buildBulletPoint('Accessibility:', 'We aim to make drone services available to individuals, startups, businesses, and institutions.'),
                      
                      _buildSectionTitle('Key Features :'),
                      _buildSmallBullet('Request professional drone services easily'),
                      _buildSmallBullet('Work with licensed drone companies and operators'),
                      _buildSmallBullet('Real-time mission tracking'),
                      _buildSmallBullet('Secure payments and mission management'),
                      _buildSmallBullet('Receive photos, videos, and reports directly in the app'),
                      _buildSmallBullet('Transparent service workflow from request to delivery'),
                      
                      _buildSectionTitle('App Version :'),
                      _buildSectionBody('Current Version: v1.0.0\nLast Update: Mar 2026'),
                      
                      _buildSectionTitle('Development Team :'),
                      _buildSectionBody(
                        'This app was developed by a youth-led team from yarmouk university passionate about civic engagement, accountability, and digital transformation, in collaboration with experts in governance and artificial intelligence.',
                      ),
                      
                      _buildSectionTitle('Contact Us :'),
                      _buildSectionBody('Email: madarapp@gmail.com\nPhone: 0777777777\nWebsite: www.madar.com'),
                      
                      _buildSectionTitle('Terms of Use :'),
                      _buildSectionBody(
                        '© 2026 – All rights reserved to Madar Team. Use of this application is subject to the Terms of Service and Privacy Policy.',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: MadarColors.navy,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: MadarColors.navy,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionBody(String body) {
    return Text(
      body,
      style: TextStyle(
        fontSize: 14,
        color: MadarColors.navy.withValues(alpha: 0.7),
        height: 1.5,
      ),
    );
  }

  Widget _buildBulletPoint(String label, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: RichText(
        text: TextSpan(
          style: TextStyle(
            fontSize: 14,
            color: MadarColors.navy.withValues(alpha: 0.7),
            height: 1.5,
            fontFamily: 'Inter',
          ),
          children: [
            const TextSpan(text: '• ', style: TextStyle(fontWeight: FontWeight.w900)),
            TextSpan(text: '$label ', style: const TextStyle(fontWeight: FontWeight.w700)),
            TextSpan(text: body),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontWeight: FontWeight.w900, color: MadarColors.navy)),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: MadarColors.navy.withValues(alpha: 0.7),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
