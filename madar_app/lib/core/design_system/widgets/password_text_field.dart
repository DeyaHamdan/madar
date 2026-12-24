import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/colors.dart';

class PasswordTextField extends StatefulWidget {
  final String label;
  final String? hint;

  const PasswordTextField({
    super.key,
    required this.label,
    this.hint,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          obscureText: _obscureText,
          decoration: InputDecoration(
            hintText: widget.hint,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12.0),
              child: SvgPicture.asset(
                'assets/icons/lock_icon.svg',
                colorFilter: const ColorFilter.mode(MadarColors.textSecondary, BlendMode.srcIn),
                width: 24,
                height: 24,
              ),
            ),
            suffixIcon: IconButton(
              icon: SvgPicture.asset(
                _obscureText ? 'assets/icons/eye_off_icon.svg' : 'assets/icons/eye_on_icon.svg',
                colorFilter: const ColorFilter.mode(MadarColors.textSecondary, BlendMode.srcIn),
                width: 24,
                height: 24,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}
