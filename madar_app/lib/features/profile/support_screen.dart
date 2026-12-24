import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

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
          'Support & Help',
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
          // Decorative shape top right
          Positioned(
            top: -50,
            right: -50,
            child: Image.asset(
              'assets/images/profile/support_bg_shape.png',
              width: 250,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: MadarColors.teal.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          
          SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 20),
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
                      const Text(
                        'FAQs :',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: MadarColors.navy,
                        ),
                      ),
                      const SizedBox(height: 20),
                      _buildFAQItem(
                        '1. How do I request a drone service?',
                        'You can request a service by going to the Request tab, selecting the service type, choosing the location, date, and time, and submitting your request. After approval, you will proceed with payment.',
                      ),
                      _buildFAQItem(
                        '2. Do I need a drone license to use the service?',
                        'No. All drone operations are handled by licensed companies and certified operators, so you don’t need any license.',
                      ),
                      _buildFAQItem(
                        '3. How long does it take for a request to be approved?',
                        'Most requests are reviewed within a few hours, but some missions may take longer if additional regulatory approval is required.',
                      ),
                      _buildFAQItem(
                        '4. What payment methods are supported?',
                        'You can pay using eFAWATEERcom, credit cards, or other supported payment methods depending on your region.',
                      ),
                      _buildFAQItem(
                        '5. Can I cancel or modify my mission request?',
                        'Yes. You can cancel or modify your request before the mission is approved or scheduled from the Mission Status screen.',
                      ),
                      _buildFAQItem(
                        '6. Are my personal data secure?',
                        'After the mission is completed, the photos, videos, or reports will be available in the Results & Delivery section.',
                      ),
                      _buildFAQItem(
                        '7. What happens if my request is rejected?',
                        'If a mission cannot be approved due to safety, regulations, or location restrictions, you will receive a notification with the reason and the option to submit a new request.',
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Need further help? Contact us directly:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: MadarColors.navy,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildContactInfo('Email: support.madar@gmail.com'),
                      _buildContactInfo('Phone: 0777777777'),
                      _buildContactInfo('Working Hours: 9:00 AM – 6:00 PM'),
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

  Widget _buildFAQItem(String question, String answer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: MadarColors.navy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            answer,
            style: TextStyle(
              fontSize: 13,
              color: MadarColors.navy.withValues(alpha: 0.7),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo(String info) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Text(
        info,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: MadarColors.navy.withValues(alpha: 0.8),
        ),
      ),
    );
  }
}
