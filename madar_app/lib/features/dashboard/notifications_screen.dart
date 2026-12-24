import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  // TOGGLE THIS FOR TESTING EMPTY/LIST STATES
  final bool showMockNotifications = true;

  final List<Map<String, String>> _mockNotifications = [
    {
      'title': 'Mission Completed',
      'message': 'Your results are ready to download.',
      'time': '1 hours ago',
      'type': 'mission',
      'route': '/history/status/1010',
    },
    {
      'title': 'Mission Started',
      'message': 'The drone is now airborne. Live tracking is available.',
      'time': '3 hours ago',
      'type': 'mission',
      'route': '/tracking',
    },
    {
      'title': 'Payment Confirmed',
      'message': 'Payment received successfully',
      'time': 'Yesterday',
      'type': 'payment',
      'route': '/payment/success',
    },
    {
      'title': 'Mission Approved',
      'message': 'Your request #10425 has been approved. Please proceed to payment.',
      'time': 'Yesterday',
      'type': 'mission',
      'route': '/history/status/10407',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> notifications = showMockNotifications ? _mockNotifications : [];

    return Scaffold(
      backgroundColor: MadarColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
          onPressed: () => context.go('/home'),
        ),
        title: const Text(
          'Notification',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: MadarColors.navy,
          ),
        ),
        centerTitle: true,
      ),
      body: notifications.isEmpty ? _buildEmptyState() : _buildListState(notifications),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 160,
            height: 160,
            decoration: const BoxDecoration(
              color: Color(0xFFF3F4F6),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/icons/notification_icon.svg',
                width: 80,
                height: 80,
                colorFilter: const ColorFilter.mode(MadarColors.teal, BlendMode.srcIn),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const Text(
            'No notification yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: MadarColors.navy,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'We’ll notify you when something happens.',
            style: TextStyle(
              fontSize: 14,
              color: MadarColors.navy.withValues(alpha: 0.6),
            ),
          ),
          const SizedBox(height: 100), // Push slightly up from exact center
        ],
      ),
    );
  }

  Widget _buildListState(List<Map<String, String>> items) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildNotificationCard(item);
      },
    );
  }

  Widget _buildNotificationCard(Map<String, String> item) {
    final bool isMission = item['type'] == 'mission';
    
    return GestureDetector(
      onTap: () {
        if (item['route'] != null) {
          context.push(item['route']!);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Notification selected: ${item['title']}')),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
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
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon background
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: MadarColors.teal.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgPicture.asset(
                  isMission 
                    ? 'assets/icons/onboarding_drone_services.svg'
                    : 'assets/icons/mission_status/payment_card_icon.svg',
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(MadarColors.teal, BlendMode.srcIn),
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title']!,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: MadarColors.navy,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['message']!,
                    style: const TextStyle(
                      fontSize: 13,
                      color: MadarColors.navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item['time']!,
                    style: TextStyle(
                      fontSize: 12,
                      color: MadarColors.navy.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
