import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    this.image,
    this.placeholder,
    this.shapeBorder,
    this.size,
    this.boxFit,
  });

  final String? image;
  final Widget? placeholder;
  final Size? size;
  final ShapeBorder? shapeBorder;
  final BoxFit? boxFit;

  @override
  Widget build(BuildContext context) {
    return ShadAvatar(
      image,
      placeholder: placeholder,
      size: size,
      shape: shapeBorder,
      fit: boxFit,
    );
  }
}
