import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design_system/theme/colors.dart';

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MadarColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: MadarColors.navy),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'Personal Information',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: MadarColors.navy,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: MadarColors.border, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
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
              _buildInfoRow(context, label: 'Full Name:', value: 'Deya Hamdan Albtoosh'),
              _buildDivider(),
              _buildInfoRow(context, label: 'National ID:', value: '0000000000'),
              _buildDivider(),
              _buildInfoRow(context, label: 'Date of Birth:', value: '02/04/2006'),
              _buildDivider(),
              _buildInfoRow(context, label: 'Nationality:', value: 'Jordanian'),
              _buildDivider(),
              _buildInfoRow(context, label: 'Gender:', value: 'Male'),
              _buildDivider(),
              _buildInfoRow(context, 
                label: 'Phone Number:', 
                value: '0776620684',
                onEdit: () => _showEditSnackBar(context, 'Phone Number'),
              ),
              _buildDivider(),
              _buildInfoRow(context, 
                label: 'Email Address:', 
                value: 'deyaham999@gmail.com',
                onEdit: () => _showEditSnackBar(context, 'Email Address'),
              ),
              _buildDivider(),
              _buildInfoRow(context, 
                label: 'Address:', 
                value: 'Irbid / Jordan',
                onEdit: () => _showEditSnackBar(context, 'Address'),
                isLast: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context, {
    required String label,
    required String value,
    VoidCallback? onEdit,
    bool isLast = false,
  }) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: MadarColors.navy,
                ),
              ),
              if (onEdit != null)
                GestureDetector(
                  onTap: onEdit,
                  child: const Text(
                    'Edit',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: MadarColors.navy,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              color: MadarColors.navy.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: Divider(height: 1, color: Color(0xFFF3F4F6)),
    );
  }

  void _showEditSnackBar(BuildContext context, String field) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Edit $field coming soon')),
    );
  }
}
