import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/design_system/theme/colors.dart';

class MissionDetailTile extends StatelessWidget {
  final String iconPath;
  final String title;
  final String value;
  final bool isSvg;
  final Color? color;
  final Widget? trailing;
  final Widget? child;

  const MissionDetailTile({
    super.key,
    required this.iconPath,
    required this.title,
    required this.value,
    this.isSvg = true,
    this.color,
    this.trailing,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? MadarColors.teal;
    final trailingWidget = trailing;
    final childWidget = child;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(18),
            ),
            child: isSvg
                ? SvgPicture.asset(
                    iconPath,
                    fit: BoxFit.contain,
                    colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                  )
                : Image.asset(iconPath, fit: BoxFit.contain),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: MadarColors.navy,
                      ),
                    ),
                    ?trailingWidget,
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 13,
                    color: MadarColors.navy.withValues(alpha: 0.6),
                  ),
                ),
                if (childWidget != null) ...[
                  const SizedBox(height: 12),
                  childWidget,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
