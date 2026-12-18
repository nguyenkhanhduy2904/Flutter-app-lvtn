// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get homepage => 'Home Page';

  @override
  String get what_you_want_today => 'What you want today...?';

  @override
  String get load_product_fail => 'Fail to load product';

  @override
  String get no_product => 'No product available';

  @override
  String get user_language => 'Language';

  @override
  String get user_address => 'Addresses';

  @override
  String get user_theme => 'Theme';

  @override
  String get user_logout => 'Log out';

  @override
  String get user_profile => 'My Profile';

  @override
  String get product_detail => 'Product Detail';

  @override
  String get product_not_found => 'Product not found';

  @override
  String get product_note_for_kitchen => 'Note for the kitchen';

  @override
  String get product_no_onion_placeholder => 'No onion, spicy,....';

  @override
  String product_please_choose(Object missing) {
    return 'Please choose $missing';
  }

  @override
  String product_add_to_your_cart(Object productname, Object quantity) {
    return 'Added $quantity $productname to your cart!';
  }

  @override
  String get product_pls_login_first => 'Please login first!';

  @override
  String product_add_to_cart(Object price) {
    return 'Add to cart · $price';
  }

  @override
  String get product_size => 'Size';

  @override
  String get product_select_size => 'Select size';

  @override
  String get product_choose_one => 'Choose one';

  @override
  String get product_none => 'None';

  @override
  String get product_pls_choose_one => 'Please choose one';

  @override
  String get product_review => 'Review';

  @override
  String get bot_home => 'Home';

  @override
  String get bot_vouchers => 'Vouchers';

  @override
  String get bot_orders => 'Orders';

  @override
  String get bot_profile => 'Profile';

  @override
  String get edited => 'edited';

  @override
  String get retry => 'Retry';

  @override
  String get no_review => 'No review';

  @override
  String get order_complaint => 'Complaint';

  @override
  String get order_review => 'Review';

  @override
  String get review_comment_hint => 'Leave a comment';

  @override
  String get review_rate_at_least_one => 'Review at least 1 item';

  @override
  String get submit => 'Submit';

  @override
  String get admin_page => 'Admin Page';

  @override
  String get admin_menu => 'Admin Menu';

  @override
  String get manage_products => 'Manage Products';

  @override
  String get manage_tags => 'Manage Tags';

  @override
  String get manage_branchs => 'Manage Branches';

  @override
  String get manage_ingredients => 'Manage Ingredients';

  @override
  String get manage_staffs => 'Manage Staff';

  @override
  String get manage_vouchers => 'Manage Vouchers';

  @override
  String get manage_campaigns => 'Manage Campaigns';

  @override
  String get create_new_product => 'Create New Product';

  @override
  String get image => 'Image';

  @override
  String get name => 'Name';

  @override
  String get status => 'Status';

  @override
  String get price => 'Price';

  @override
  String get action => 'Action';

  @override
  String get edit => 'Edit';

  @override
  String get unit => 'Unit';

  @override
  String get branch => 'Branch';

  @override
  String error_update_staff_info(Object error) {
    return 'Error updating staff info: $error';
  }

  @override
  String get success_update_staff_info => 'Success update staff info';

  @override
  String get create_staff => 'Create staff';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get displayname => 'Display name';

  @override
  String get select_branch => 'Select a branch';

  @override
  String get save => 'Save';

  @override
  String get field_required => 'This field is required';

  @override
  String get invalid_email => 'Invalid email address';

  @override
  String get password_lenght_invalid => 'Password must be 8 to 72 characters';

  @override
  String get create_staff_failed => 'Failed to create staff';

  @override
  String get create_staff_success => 'Staff created successfully';

  @override
  String error_create_staff(Object message) {
    return 'Failed to create staff: $message';
  }

  @override
  String get staff_menu => 'Staff menu';

  @override
  String get branch_stock => 'Branch stock';

  @override
  String get quantity => 'Quantity';

  @override
  String get staff_branch_load_failed =>
      'Couldn\'t load your branch information';

  @override
  String get import_ingredient => 'Import';

  @override
  String get import_quantity => 'Quantity to add';

  @override
  String get current_quantity => 'Current quantity';

  @override
  String get invalid_quantity => 'Enter a quantity greater than 0';

  @override
  String get import_ingredient_success => 'Stock updated';

  @override
  String error_import_ingredient(String message) {
    return 'Failed to update stock: $message';
  }

  @override
  String get cancel => 'Cancel';
}
