import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('vi'),
  ];

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @homepage.
  ///
  /// In en, this message translates to:
  /// **'Home Page'**
  String get homepage;

  /// No description provided for @what_you_want_today.
  ///
  /// In en, this message translates to:
  /// **'What you want today...?'**
  String get what_you_want_today;

  /// No description provided for @load_product_fail.
  ///
  /// In en, this message translates to:
  /// **'Fail to load product'**
  String get load_product_fail;

  /// No description provided for @no_product.
  ///
  /// In en, this message translates to:
  /// **'No product available'**
  String get no_product;

  /// No description provided for @user_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get user_language;

  /// No description provided for @user_address.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get user_address;

  /// No description provided for @user_theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get user_theme;

  /// No description provided for @user_logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get user_logout;

  /// No description provided for @user_profile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get user_profile;

  /// No description provided for @product_detail.
  ///
  /// In en, this message translates to:
  /// **'Product Detail'**
  String get product_detail;

  /// No description provided for @product_not_found.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get product_not_found;

  /// No description provided for @product_note_for_kitchen.
  ///
  /// In en, this message translates to:
  /// **'Note for the kitchen'**
  String get product_note_for_kitchen;

  /// No description provided for @product_no_onion_placeholder.
  ///
  /// In en, this message translates to:
  /// **'No onion, spicy,....'**
  String get product_no_onion_placeholder;

  /// No description provided for @product_please_choose.
  ///
  /// In en, this message translates to:
  /// **'Please choose {missing}'**
  String product_please_choose(Object missing);

  /// No description provided for @product_add_to_your_cart.
  ///
  /// In en, this message translates to:
  /// **'Added {quantity} {productname} to your cart!'**
  String product_add_to_your_cart(Object productname, Object quantity);

  /// No description provided for @product_pls_login_first.
  ///
  /// In en, this message translates to:
  /// **'Please login first!'**
  String get product_pls_login_first;

  /// No description provided for @product_add_to_cart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart · {price}'**
  String product_add_to_cart(Object price);

  /// No description provided for @product_size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get product_size;

  /// No description provided for @product_select_size.
  ///
  /// In en, this message translates to:
  /// **'Select size'**
  String get product_select_size;

  /// No description provided for @product_choose_one.
  ///
  /// In en, this message translates to:
  /// **'Choose one'**
  String get product_choose_one;

  /// No description provided for @product_none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get product_none;

  /// No description provided for @product_pls_choose_one.
  ///
  /// In en, this message translates to:
  /// **'Please choose one'**
  String get product_pls_choose_one;

  /// No description provided for @product_review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get product_review;

  /// No description provided for @bot_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get bot_home;

  /// No description provided for @bot_vouchers.
  ///
  /// In en, this message translates to:
  /// **'Vouchers'**
  String get bot_vouchers;

  /// No description provided for @bot_orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get bot_orders;

  /// No description provided for @bot_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get bot_profile;

  /// No description provided for @edited.
  ///
  /// In en, this message translates to:
  /// **'edited'**
  String get edited;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @no_review.
  ///
  /// In en, this message translates to:
  /// **'No review'**
  String get no_review;

  /// No description provided for @order_complaint.
  ///
  /// In en, this message translates to:
  /// **'Complaint'**
  String get order_complaint;

  /// No description provided for @order_review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get order_review;

  /// No description provided for @review_comment_hint.
  ///
  /// In en, this message translates to:
  /// **'Leave a comment'**
  String get review_comment_hint;

  /// No description provided for @review_rate_at_least_one.
  ///
  /// In en, this message translates to:
  /// **'Review at least 1 item'**
  String get review_rate_at_least_one;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @admin_page.
  ///
  /// In en, this message translates to:
  /// **'Admin Page'**
  String get admin_page;

  /// No description provided for @admin_menu.
  ///
  /// In en, this message translates to:
  /// **'Admin Menu'**
  String get admin_menu;

  /// No description provided for @manage_products.
  ///
  /// In en, this message translates to:
  /// **'Manage Products'**
  String get manage_products;

  /// No description provided for @manage_tags.
  ///
  /// In en, this message translates to:
  /// **'Manage Tags'**
  String get manage_tags;

  /// No description provided for @manage_branchs.
  ///
  /// In en, this message translates to:
  /// **'Manage Branches'**
  String get manage_branchs;

  /// No description provided for @manage_ingredients.
  ///
  /// In en, this message translates to:
  /// **'Manage Ingredients'**
  String get manage_ingredients;

  /// No description provided for @manage_staffs.
  ///
  /// In en, this message translates to:
  /// **'Manage Staff'**
  String get manage_staffs;

  /// No description provided for @manage_vouchers.
  ///
  /// In en, this message translates to:
  /// **'Manage Vouchers'**
  String get manage_vouchers;

  /// No description provided for @manage_campaigns.
  ///
  /// In en, this message translates to:
  /// **'Manage Campaigns'**
  String get manage_campaigns;

  /// No description provided for @create_new_product.
  ///
  /// In en, this message translates to:
  /// **'Create New Product'**
  String get create_new_product;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @action.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get action;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unit;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branch;

  /// No description provided for @error_update_staff_info.
  ///
  /// In en, this message translates to:
  /// **'Error updating staff info: {error}'**
  String error_update_staff_info(Object error);

  /// No description provided for @success_update_staff_info.
  ///
  /// In en, this message translates to:
  /// **'Success update staff info'**
  String get success_update_staff_info;

  /// No description provided for @create_staff.
  ///
  /// In en, this message translates to:
  /// **'Create staff'**
  String get create_staff;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @displayname.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayname;

  /// No description provided for @select_branch.
  ///
  /// In en, this message translates to:
  /// **'Select a branch'**
  String get select_branch;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @field_required.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get field_required;

  /// No description provided for @invalid_email.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get invalid_email;

  /// No description provided for @password_lenght_invalid.
  ///
  /// In en, this message translates to:
  /// **'Password must be 8 to 72 characters'**
  String get password_lenght_invalid;

  /// No description provided for @create_staff_failed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create staff'**
  String get create_staff_failed;

  /// No description provided for @create_staff_success.
  ///
  /// In en, this message translates to:
  /// **'Staff created successfully'**
  String get create_staff_success;

  /// No description provided for @error_create_staff.
  ///
  /// In en, this message translates to:
  /// **'Failed to create staff: {message}'**
  String error_create_staff(Object message);

  /// No description provided for @staff_menu.
  ///
  /// In en, this message translates to:
  /// **'Staff menu'**
  String get staff_menu;

  /// No description provided for @branch_stock.
  ///
  /// In en, this message translates to:
  /// **'Branch stock'**
  String get branch_stock;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @staff_branch_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your branch information'**
  String get staff_branch_load_failed;

  /// No description provided for @import_ingredient.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get import_ingredient;

  /// No description provided for @import_quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity to add'**
  String get import_quantity;

  /// No description provided for @current_quantity.
  ///
  /// In en, this message translates to:
  /// **'Current quantity'**
  String get current_quantity;

  /// No description provided for @invalid_quantity.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity greater than 0'**
  String get invalid_quantity;

  /// No description provided for @import_ingredient_success.
  ///
  /// In en, this message translates to:
  /// **'Stock updated'**
  String get import_ingredient_success;

  /// No description provided for @error_import_ingredient.
  ///
  /// In en, this message translates to:
  /// **'Failed to update stock: {message}'**
  String error_import_ingredient(String message);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'vi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
