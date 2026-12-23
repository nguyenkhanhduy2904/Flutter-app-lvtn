class AppSelectOption<T> {
  const AppSelectOption({
    required this.value,
    required this.label,
    this.description,
  });

  final T value;
  final String label;

  /// Second line under the label in the open list.
  final String? description;
}
