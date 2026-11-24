import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_image_picker.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_multiple_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_table_column.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';

class WidgetShowcasePage extends StatefulWidget {
  const WidgetShowcasePage({super.key});

  @override
  State<WidgetShowcasePage> createState() => _WidgetShowcasePageState();
}

class _WidgetShowcasePageState extends State<WidgetShowcasePage> {
  final TextEditingController _nameController = TextEditingController(
    text: 'Margherita Pizza',
  );
  final TextEditingController _emailController = TextEditingController(
    text: 'chef@restaurant.app',
  );

  String? _selectedStatus;
  Set<String> _selectedTags = {'Signature', 'Popular'};
  List<XFile> _showcaseImages = [];

  final List<AppSelectOption<String>> _statusOptions = const [
    AppSelectOption(value: 'draft', label: 'Draft'),
    AppSelectOption(value: 'review', label: 'In review'),
    AppSelectOption(value: 'approved', label: 'Approved'),
    AppSelectOption(value: 'archived', label: 'Archived'),
  ];

  final List<AppSelectOption<String>> _tagOptions = const [
    AppSelectOption(value: 'Signature', label: 'Signature'),
    AppSelectOption(value: 'Popular', label: 'Popular'),
    AppSelectOption(value: 'Vegetarian', label: 'Vegetarian'),
    AppSelectOption(value: 'Quick', label: 'Quick'),
    AppSelectOption(value: 'Family', label: 'Family'),
    AppSelectOption(value: 'Chef Pick', label: 'Chef Pick'),
  ];

  final List<_TableRow> _tableRows = const [
    _TableRow(name: 'Crispy Chicken', category: 'Main', price: '€18.90'),
    _TableRow(name: 'Classic Burger', category: 'Main', price: '€16.50'),
    _TableRow(name: 'Green Salad', category: 'Side', price: '€9.25'),
    _TableRow(name: 'Citrus Tea', category: 'Drink', price: '€4.80'),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widget Showcase'), centerTitle: false),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Component preview library',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Review the core widgets available in the app before integrating them into forms and screens.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Buttons',
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    AppButton(
                      variant: AppButtonVariant.primary,
                      onPressed: () => AppToast.success(
                        context,
                        title: 'Primary button pressed',
                        description: 'This is a primary action example.',
                      ),
                      child: const Text('Primary'),
                    ),
                    AppButton(
                      variant: AppButtonVariant.secondary,
                      onPressed: () {},
                      child: const Text('Secondary'),
                    ),
                    AppButton(
                      variant: AppButtonVariant.outline,
                      onPressed: () {},
                      child: const Text('Outline'),
                    ),
                    AppButton(
                      variant: AppButtonVariant.ghost,
                      onPressed: () {},
                      child: const Text('Ghost'),
                    ),
                    AppButton(
                      variant: AppButtonVariant.destructive,
                      onPressed: () => AppToast.error(
                        context,
                        title: 'Destructive action',
                        description: 'This example simulates a risky action.',
                      ),
                      child: const Text('Destructive'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Text inputs',
                child: Column(
                  children: [
                    AppInputField(
                      label: 'Menu item',
                      controller: _nameController,
                      placeholder: 'Enter dish name',
                      leadingIcon: const Icon(Icons.restaurant_menu_outlined),
                    ),
                    const SizedBox(height: 16),
                    AppInputField(
                      label: 'Manager email',
                      controller: _emailController,
                      keyboardInputType: TextInputType.emailAddress,
                      placeholder: 'email@restaurant.app',
                      leadingIcon: const Icon(Icons.mail_outline),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Single select',
                child: AppSingleSelect<String>(
                  label: 'Approval status',
                  placeholder: 'Choose a status',
                  options: _statusOptions,
                  initialValue: 'review',
                  selectedValue: _selectedStatus,
                  onChanged: (value) {
                    setState(() {
                      _selectedStatus = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Multiple select',
                child: AppMultipleSelect<String>(
                  label: 'Tags',
                  placeholder: 'Select tags',
                  options: _tagOptions,
                  initialValue: _selectedTags,
                  selectedValues: _selectedTags,
                  onChanged: (values) {
                    setState(() {
                      _selectedTags = values;
                    });
                  },
                ),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Image picker',
                child: AppImagePicker(
                  images: _showcaseImages,
                  onChanged: (images) {
                    setState(() {
                      _showcaseImages = images;
                    });
                  },
                ),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Table',
                child: SizedBox(
                  height: 300,
                  child: AppTable<_TableRow>(
                    items: _tableRows,
                    columns: [
                      AppTableColumn<_TableRow>(
                        title: 'Name',
                        builder: (item) => Text(item.name),
                      ),
                      AppTableColumn<_TableRow>(
                        title: 'Category',
                        builder: (item) => Text(item.category),
                      ),
                      AppTableColumn<_TableRow>(
                        title: 'Price',
                        builder: (item) => Text(item.price),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'Toast',
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    AppButton(
                      variant: AppButtonVariant.primary,
                      onPressed: () => AppToast.success(
                        context,
                        title: 'Saved successfully',
                        description: 'The menu item was updated.',
                      ),
                      child: const Text('Success toast'),
                    ),
                    AppButton(
                      variant: AppButtonVariant.outline,
                      onPressed: () => AppToast.error(
                        context,
                        title: 'Error occurred',
                        description: 'Please try again in a moment.',
                      ),
                      child: const Text('Error toast'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _TableRow {
  const _TableRow({
    required this.name,
    required this.category,
    required this.price,
  });

  final String name;
  final String category;
  final String price;
}
