import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Boxes for the codes the backend emails: uppercase letters and digits.
class AppCodeInput extends StatelessWidget {
  const AppCodeInput({
    super.key,
    required this.enabled,
    required this.onChanged,
  });

  static const length = 8;

  final bool enabled;

  /// Empty boxes are reported as spaces.
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    const group = ShadInputOTPGroup(
      children: [
        ShadInputOTPSlot(width: 32, padding: EdgeInsets.zero),
        ShadInputOTPSlot(width: 32, padding: EdgeInsets.zero),
        ShadInputOTPSlot(width: 32, padding: EdgeInsets.zero),
        ShadInputOTPSlot(width: 32, padding: EdgeInsets.zero),
      ],
    );

    // Scales down on very narrow screens instead of overflowing.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: ShadInputOTP(
        maxLength: length,
        enabled: enabled,
        onChanged: onChanged,
        // Drops spaces and symbols from pasted text and uppercases the rest.
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp('[A-Za-z0-9]')),
          LengthLimitingTextInputFormatter(length),
          TextInputFormatter.withFunction(
            (_, value) => value.copyWith(text: value.text.toUpperCase()),
          ),
        ],
        children: const [group, group],
      ),
    );
  }
}
