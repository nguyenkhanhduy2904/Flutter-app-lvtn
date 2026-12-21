import 'package:flutter/material.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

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
              return "Please enter a value";
            }
            final parsed = double.tryParse(v.trim().replaceAll(",", "."));
            if (parsed == null) {
              return "Please enter a valid value";
            }
            if (parsed <= 0 || parsed > 20) {
              return "Delivery distance must between 0 and 20";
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
              return "Please enter a value";
            }
            final parsed = double.tryParse(v.trim());
            if (parsed == null) {
              return "Please enter a valid value";
            }
            if (parsed <= 0) {
              return "Discount value cannot be less than 0";
            }
            return null;
          },
        ),
      ],
    );
  }
}
