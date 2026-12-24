import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme/radius.dart';

class OtpInput extends StatelessWidget {
  final int length;

  const OtpInput({super.key, this.length = 6});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(length, (index) {
        return Container(
          width: 45,
          height: 55,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: MadarColors.surface,
            border: Border.all(color: MadarColors.border),
            borderRadius: MadarRadius.borderRadiusMd,
          ),
          child: Text(
            index == 0 ? '7' : '', // Placeholder for mock UI
            style: Theme.of(context).textTheme.titleLarge,
          ),
        );
      }),
    );
  }
}
