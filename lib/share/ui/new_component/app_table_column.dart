import 'package:flutter/cupertino.dart';

class AppTableColumn<T> {
  final String title;
  final double? width;
  final Widget Function(T item) builder;

  const AppTableColumn({required this.title, required this.builder,  this.width});
}
