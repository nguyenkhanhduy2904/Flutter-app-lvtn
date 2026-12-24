import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

/// Extra form fields for this voucher type: the discount percentage.
/// The error messages are translated.
class OrderPercentageDiscountVoucher extends StatefulWidget {
  const OrderPercentageDiscountVoucher({super.key});

  @override
  State<OrderPercentageDiscountVoucher> createState() =>
      _OrderPercentageDiscountVoucherState();
}

class _OrderPercentageDiscountVoucherState
    extends State<OrderPercentageDiscountVoucher> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppInputField(
          id: "percentage",
          controller: controller,
          label: context.l10n.percentage,
          keyboardInputType: TextInputType.numberWithOptions(
            signed: false,
            decimal: true,
          ),
          validator: (v) {
            if (v == null || v.isEmpty) {
              return context.l10n.voucher_value_required;
            }
            final parsed = double.tryParse(v.trim().replaceAll(",", "."));
            if (parsed == null) {
              return context.l10n.voucher_value_invalid;
            }
            if (parsed <= 0 || parsed > 100) {
              return context.l10n.voucher_percentage_range;
            }
            return null;
          },
        ),
      ],
    );
  }
}
