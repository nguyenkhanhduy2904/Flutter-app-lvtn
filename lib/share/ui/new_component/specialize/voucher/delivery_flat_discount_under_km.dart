import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

/// Extra form fields for this voucher type: the distance limit and discount amount.
/// The error messages are translated.
class DeliveryFlatDiscountUnderKm extends StatefulWidget {
  const DeliveryFlatDiscountUnderKm({super.key});

  @override
  State<DeliveryFlatDiscountUnderKm> createState() =>
      _DeliveryFlatDiscountUnderKmState();
}

class _DeliveryFlatDiscountUnderKmState
    extends State<DeliveryFlatDiscountUnderKm> {
  final kmController = TextEditingController();
  final discountAmountController = TextEditingController();

  @override
  void dispose() {
    kmController.dispose();
    discountAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 16,
      children: [
        AppInputField(
          id: "km",
          controller: kmController,
          label: context.l10n.underKm,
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
            if (parsed <= 0 || parsed > 20) {
              return context.l10n.voucher_distance_range;
            }
            return null;
          },
        ),
        AppInputField(
          id: "discountAmount",
          controller: discountAmountController,
          label: context.l10n.discountAmount,
          keyboardInputType: TextInputType.numberWithOptions(
            signed: false,
            decimal: false,
          ),
          validator: (v) {
            if (v == null || v.isEmpty) {
              return context.l10n.voucher_value_required;
            }
            final parsed = double.tryParse(v.trim());
            if (parsed == null) {
              return context.l10n.voucher_value_invalid;
            }
            if (parsed <= 0) {
              return context.l10n.voucher_discount_positive;
            }
            return null;
          },
        ),
      ],
    );
  }
}
