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

  /// No description provided for @review_submitted.
  ///
  /// In en, this message translates to:
  /// **'Review submitted'**
  String get review_submitted;

  /// No description provided for @review_submit_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t submit your review'**
  String get review_submit_failed;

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

  /// No description provided for @quantity_not_a_number.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be a number'**
  String get quantity_not_a_number;

  /// No description provided for @import_ingredient_success.
  ///
  /// In en, this message translates to:
  /// **'Stock updated'**
  String get import_ingredient_success;

  /// No description provided for @stock_status_in_stock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get stock_status_in_stock;

  /// No description provided for @stock_status_out_of_stock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get stock_status_out_of_stock;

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

  /// No description provided for @noAddressesFound.
  ///
  /// In en, this message translates to:
  /// **'No addresses found.'**
  String get noAddressesFound;

  /// No description provided for @donTHaveAn.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get donTHaveAn;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @loginWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Login with Google'**
  String get loginWithGoogle;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccount;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @passwordAndConfirmedPassword.
  ///
  /// In en, this message translates to:
  /// **'Password and Confirmed password are not the same'**
  String get passwordAndConfirmedPassword;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get longitude;

  /// No description provided for @latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get latitude;

  /// No description provided for @changeProductAvailability.
  ///
  /// In en, this message translates to:
  /// **'Change product availability'**
  String get changeProductAvailability;

  /// No description provided for @leaveOffToKeep.
  ///
  /// In en, this message translates to:
  /// **'Leave off to keep the current products as they are'**
  String get leaveOffToKeep;

  /// No description provided for @productAvailability.
  ///
  /// In en, this message translates to:
  /// **'Product availability'**
  String get productAvailability;

  /// No description provided for @allProducts.
  ///
  /// In en, this message translates to:
  /// **'All products'**
  String get allProducts;

  /// No description provided for @allProductsExcept.
  ///
  /// In en, this message translates to:
  /// **'All products except...'**
  String get allProductsExcept;

  /// No description provided for @chooseTheProductsThis.
  ///
  /// In en, this message translates to:
  /// **'Choose the products this branch does not sell'**
  String get chooseTheProductsThis;

  /// No description provided for @excludedProducts.
  ///
  /// In en, this message translates to:
  /// **'Excluded products'**
  String get excludedProducts;

  /// No description provided for @yourCart.
  ///
  /// In en, this message translates to:
  /// **'Your cart'**
  String get yourCart;

  /// No description provided for @yourCartIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get yourCartIsEmpty;

  /// No description provided for @cartAddNote.
  ///
  /// In en, this message translates to:
  /// **'Add note'**
  String get cartAddNote;

  /// No description provided for @cartBrowseMenu.
  ///
  /// In en, this message translates to:
  /// **'Browse menu'**
  String get cartBrowseMenu;

  /// No description provided for @cartSubtotalHint.
  ///
  /// In en, this message translates to:
  /// **'Before delivery fee and discounts'**
  String get cartSubtotalHint;

  /// No description provided for @proceedToCheckout.
  ///
  /// In en, this message translates to:
  /// **'Proceed to checkout'**
  String get proceedToCheckout;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get active;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'INACTIVE'**
  String get inactive;

  /// No description provided for @ingredientName.
  ///
  /// In en, this message translates to:
  /// **'Ingredient Name'**
  String get ingredientName;

  /// No description provided for @ingredientDescription.
  ///
  /// In en, this message translates to:
  /// **'Ingredient Description'**
  String get ingredientDescription;

  /// No description provided for @ingredientUnit.
  ///
  /// In en, this message translates to:
  /// **'Ingredient Unit'**
  String get ingredientUnit;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @active2.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active2;

  /// No description provided for @ingredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get ingredients;

  /// No description provided for @orderSuccessfullyCancelled.
  ///
  /// In en, this message translates to:
  /// **'Order successfully cancelled'**
  String get orderSuccessfullyCancelled;

  /// No description provided for @couldNotCancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel order'**
  String get couldNotCancelOrder;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order {orderId}'**
  String order(String orderId);

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @deliveryTo.
  ///
  /// In en, this message translates to:
  /// **'Delivery to: {address}'**
  String deliveryTo(String address);

  /// No description provided for @contactPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone: {contactPhone}'**
  String contactPhone(String contactPhone);

  /// No description provided for @forText.
  ///
  /// In en, this message translates to:
  /// **'For: {contactName}'**
  String forText(String contactName);

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get items;

  /// No description provided for @pricing.
  ///
  /// In en, this message translates to:
  /// **'Pricing:'**
  String get pricing;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total: {priceBeforeDiscount}'**
  String total(String priceBeforeDiscount);

  /// No description provided for @orderDiscount.
  ///
  /// In en, this message translates to:
  /// **'Order Discount: {orderDiscount}'**
  String orderDiscount(String orderDiscount);

  /// No description provided for @deliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fee: {deliveryFee}'**
  String deliveryFee(String deliveryFee);

  /// No description provided for @deliveryDiscount.
  ///
  /// In en, this message translates to:
  /// **'Delivery Discount: {deliveryDiscount}'**
  String deliveryDiscount(String deliveryDiscount);

  /// No description provided for @finalPrice.
  ///
  /// In en, this message translates to:
  /// **'Final price: {finalPrice}'**
  String finalPrice(String finalPrice);

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment Method: {name}'**
  String paymentMethod(String name);

  /// No description provided for @status2.
  ///
  /// In en, this message translates to:
  /// **'Status: {name}'**
  String status2(String name);

  /// No description provided for @cancelOrder.
  ///
  /// In en, this message translates to:
  /// **'Cancel Order'**
  String get cancelOrder;

  /// No description provided for @areYouSureYou.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this order?'**
  String get areYouSureYou;

  /// No description provided for @thisActionCanNot.
  ///
  /// In en, this message translates to:
  /// **'This action can not be undone. Your order will be cancelled.'**
  String get thisActionCanNot;

  /// No description provided for @keepOrder.
  ///
  /// In en, this message translates to:
  /// **'Keep order'**
  String get keepOrder;

  /// No description provided for @cancelOrder2.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get cancelOrder2;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'Order History'**
  String get orderHistory;

  /// No description provided for @createOrderSuccessOrder.
  ///
  /// In en, this message translates to:
  /// **'Create Order success, order id: {orderId}'**
  String createOrderSuccessOrder(String orderId);

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @chooseVouchers.
  ///
  /// In en, this message translates to:
  /// **'Choose vouchers'**
  String get chooseVouchers;

  /// No description provided for @placeOrder.
  ///
  /// In en, this message translates to:
  /// **'Place order'**
  String get placeOrder;

  /// No description provided for @paymentMethod2.
  ///
  /// In en, this message translates to:
  /// **'Payment method:'**
  String get paymentMethod2;

  /// No description provided for @errorLoadingPreviewOrder.
  ///
  /// In en, this message translates to:
  /// **'Error loading preview order'**
  String get errorLoadingPreviewOrder;

  /// No description provided for @unitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get unitPrice;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @addOption.
  ///
  /// In en, this message translates to:
  /// **'Add option'**
  String get addOption;

  /// No description provided for @option.
  ///
  /// In en, this message translates to:
  /// **'Option'**
  String get option;

  /// No description provided for @eGSpiceLevel.
  ///
  /// In en, this message translates to:
  /// **'e.g. Spice level'**
  String get eGSpiceLevel;

  /// No description provided for @customerMustChooseOne.
  ///
  /// In en, this message translates to:
  /// **'Customer must choose one'**
  String get customerMustChooseOne;

  /// No description provided for @eGMedium.
  ///
  /// In en, this message translates to:
  /// **'e.g. Medium'**
  String get eGMedium;

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItem;

  /// No description provided for @productCreated.
  ///
  /// In en, this message translates to:
  /// **'Product created'**
  String get productCreated;

  /// No description provided for @newProduct.
  ///
  /// In en, this message translates to:
  /// **'New product · {value}'**
  String newProduct(String value);

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @basics.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get basics;

  /// No description provided for @images.
  ///
  /// In en, this message translates to:
  /// **'Images ({length})'**
  String images(String length);

  /// No description provided for @noImages.
  ///
  /// In en, this message translates to:
  /// **'No images'**
  String get noImages;

  /// No description provided for @main.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get main;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options ({length})'**
  String options(String length);

  /// No description provided for @noOptions.
  ///
  /// In en, this message translates to:
  /// **'No options'**
  String get noOptions;

  /// No description provided for @required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get required;

  /// No description provided for @sizes.
  ///
  /// In en, this message translates to:
  /// **'Sizes ({length})'**
  String sizes(String length);

  /// No description provided for @noSizes.
  ///
  /// In en, this message translates to:
  /// **'No sizes'**
  String get noSizes;

  /// No description provided for @addSize.
  ///
  /// In en, this message translates to:
  /// **'Add size'**
  String get addSize;

  /// No description provided for @additionalPrice.
  ///
  /// In en, this message translates to:
  /// **'Additional price'**
  String get additionalPrice;

  /// No description provided for @addedToTheBase.
  ///
  /// In en, this message translates to:
  /// **'Added to the base price. Use 0 for none.'**
  String get addedToTheBase;

  /// No description provided for @addIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get addIngredient;

  /// No description provided for @ingredient.
  ///
  /// In en, this message translates to:
  /// **'Ingredient'**
  String get ingredient;

  /// No description provided for @qty.
  ///
  /// In en, this message translates to:
  /// **'Qty'**
  String get qty;

  /// No description provided for @tagName.
  ///
  /// In en, this message translates to:
  /// **'Tag name'**
  String get tagName;

  /// No description provided for @managingOrder.
  ///
  /// In en, this message translates to:
  /// **'Managing Order'**
  String get managingOrder;

  /// No description provided for @noOrdersHere.
  ///
  /// In en, this message translates to:
  /// **'No orders here'**
  String get noOrdersHere;

  /// No description provided for @orderStatusUpdated.
  ///
  /// In en, this message translates to:
  /// **'Order status updated'**
  String get orderStatusUpdated;

  /// No description provided for @errorUpdateStatus.
  ///
  /// In en, this message translates to:
  /// **'Error update status: {errorMessage}'**
  String errorUpdateStatus(String errorMessage);

  /// No description provided for @changeAvatar.
  ///
  /// In en, this message translates to:
  /// **'Change Avatar'**
  String get changeAvatar;

  /// No description provided for @imagePicker.
  ///
  /// In en, this message translates to:
  /// **'Image Picker'**
  String get imagePicker;

  /// No description provided for @uploadError.
  ///
  /// In en, this message translates to:
  /// **'Upload Error'**
  String get uploadError;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @personalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal info'**
  String get personalInfo;

  /// No description provided for @thisIsHowOthers.
  ///
  /// In en, this message translates to:
  /// **'This is how others will see you.'**
  String get thisIsHowOthers;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @pleaseSelectAGender.
  ///
  /// In en, this message translates to:
  /// **'Please select a gender'**
  String get pleaseSelectAGender;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileUpdated;

  /// No description provided for @couldNotSaveYour.
  ///
  /// In en, this message translates to:
  /// **'Could not save your profile'**
  String get couldNotSaveYour;

  /// No description provided for @chooseVoucher.
  ///
  /// In en, this message translates to:
  /// **'Choose voucher'**
  String get chooseVoucher;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @claimSuccess.
  ///
  /// In en, this message translates to:
  /// **'Claim {voucherName} success'**
  String claimSuccess(String voucherName);

  /// No description provided for @errorClaimVoucher.
  ///
  /// In en, this message translates to:
  /// **'Error claim voucher'**
  String get errorClaimVoucher;

  /// No description provided for @claimVoucher.
  ///
  /// In en, this message translates to:
  /// **'Claim voucher'**
  String get claimVoucher;

  /// No description provided for @claim.
  ///
  /// In en, this message translates to:
  /// **'Claim'**
  String get claim;

  /// No description provided for @successCreateNewVoucher.
  ///
  /// In en, this message translates to:
  /// **'Success create new voucher: {voucherName}'**
  String successCreateNewVoucher(String voucherName);

  /// No description provided for @errorCreatingVoucher.
  ///
  /// In en, this message translates to:
  /// **'Error creating voucher'**
  String get errorCreatingVoucher;

  /// No description provided for @createVoucher.
  ///
  /// In en, this message translates to:
  /// **'Create voucher'**
  String get createVoucher;

  /// No description provided for @voucherName.
  ///
  /// In en, this message translates to:
  /// **'Voucher name'**
  String get voucherName;

  /// No description provided for @voucherCode.
  ///
  /// In en, this message translates to:
  /// **'Voucher Code'**
  String get voucherCode;

  /// No description provided for @maxClaim.
  ///
  /// In en, this message translates to:
  /// **'Max claim'**
  String get maxClaim;

  /// No description provided for @voucherDescription.
  ///
  /// In en, this message translates to:
  /// **'Voucher description...'**
  String get voucherDescription;

  /// No description provided for @voucherType.
  ///
  /// In en, this message translates to:
  /// **'Voucher Type'**
  String get voucherType;

  /// No description provided for @target.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get target;

  /// No description provided for @myVouchers.
  ///
  /// In en, this message translates to:
  /// **'My vouchers'**
  String get myVouchers;

  /// No description provided for @detail.
  ///
  /// In en, this message translates to:
  /// **'Detail'**
  String get detail;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @paginationRange.
  ///
  /// In en, this message translates to:
  /// **'{first}-{last} of {totalItems}'**
  String paginationRange(int first, int last, int totalItems);

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {totalPages}'**
  String pageOf(String page, String totalPages);

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add image ({length}/{maxItems})'**
  String addImage(String length, String maxItems);

  /// No description provided for @tapAnImageTo.
  ///
  /// In en, this message translates to:
  /// **'Tap an image to remove it.'**
  String get tapAnImageTo;

  /// No description provided for @tapToChooseImages.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose images'**
  String get tapToChooseImages;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get search;

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// No description provided for @eGNoOnions.
  ///
  /// In en, this message translates to:
  /// **'e.g. no onions, extra spicy'**
  String get eGNoOnions;

  /// No description provided for @underKm.
  ///
  /// In en, this message translates to:
  /// **'Under KM'**
  String get underKm;

  /// No description provided for @discountAmount.
  ///
  /// In en, this message translates to:
  /// **'Discount Amount'**
  String get discountAmount;

  /// No description provided for @percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage: '**
  String get percentage;

  /// No description provided for @theme_system.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get theme_system;

  /// No description provided for @theme_light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get theme_light;

  /// No description provided for @theme_dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get theme_dark;

  /// No description provided for @new_arrival.
  ///
  /// In en, this message translates to:
  /// **'New Arrival'**
  String get new_arrival;

  /// No description provided for @best_sell.
  ///
  /// In en, this message translates to:
  /// **'Best Seller'**
  String get best_sell;

  /// No description provided for @all_products.
  ///
  /// In en, this message translates to:
  /// **'All Product'**
  String get all_products;

  /// No description provided for @see_all.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get see_all;

  /// No description provided for @no_address_yet.
  ///
  /// In en, this message translates to:
  /// **'No address yet'**
  String get no_address_yet;

  /// No description provided for @add_address.
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get add_address;

  /// No description provided for @add_address_description.
  ///
  /// In en, this message translates to:
  /// **'Enter the details of your new address.'**
  String get add_address_description;

  /// No description provided for @address_name_label.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get address_name_label;

  /// No description provided for @address_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Home, Office...'**
  String get address_name_hint;

  /// No description provided for @address_detail_label.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address_detail_label;

  /// No description provided for @address_detail_hint.
  ///
  /// In en, this message translates to:
  /// **'Street, ward, district, city'**
  String get address_detail_hint;

  /// No description provided for @set_as_default_address.
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get set_as_default_address;

  /// No description provided for @default_label.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get default_label;

  /// No description provided for @invalid_phone.
  ///
  /// In en, this message translates to:
  /// **'Invalid Phone'**
  String get invalid_phone;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @no_voucher_description.
  ///
  /// In en, this message translates to:
  /// **'No description available for this voucher.'**
  String get no_voucher_description;

  /// No description provided for @orders_ongoing.
  ///
  /// In en, this message translates to:
  /// **'On going'**
  String get orders_ongoing;

  /// No description provided for @orders_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get orders_completed;

  /// No description provided for @orders_failed.
  ///
  /// In en, this message translates to:
  /// **'Cancelled / failed'**
  String get orders_failed;

  /// No description provided for @no_orders_in_group.
  ///
  /// In en, this message translates to:
  /// **'No orders here yet'**
  String get no_orders_in_group;

  /// No description provided for @od_vouchers.
  ///
  /// In en, this message translates to:
  /// **'Vouchers'**
  String get od_vouchers;

  /// No description provided for @od_address.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get od_address;

  /// No description provided for @od_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get od_phone;

  /// No description provided for @od_contact.
  ///
  /// In en, this message translates to:
  /// **'Receiver'**
  String get od_contact;

  /// No description provided for @od_subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get od_subtotal;

  /// No description provided for @od_order_discount.
  ///
  /// In en, this message translates to:
  /// **'Order discount'**
  String get od_order_discount;

  /// No description provided for @od_delivery_fee.
  ///
  /// In en, this message translates to:
  /// **'Delivery fee'**
  String get od_delivery_fee;

  /// No description provided for @od_delivery_discount.
  ///
  /// In en, this message translates to:
  /// **'Delivery discount'**
  String get od_delivery_discount;

  /// No description provided for @od_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get od_total;

  /// No description provided for @od_payment_method.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get od_payment_method;

  /// No description provided for @od_payment_status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get od_payment_status;

  /// No description provided for @od_pay_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get od_pay_pending;

  /// No description provided for @od_pay_completed.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get od_pay_completed;

  /// No description provided for @od_pay_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get od_pay_cancelled;

  /// No description provided for @od_pay_failed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get od_pay_failed;

  /// No description provided for @od_refund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get od_refund;

  /// No description provided for @od_refund_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get od_refund_pending;

  /// No description provided for @od_refund_note.
  ///
  /// In en, this message translates to:
  /// **'Your payment will be refunded by the restaurant.'**
  String get od_refund_note;

  /// No description provided for @order_status_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get order_status_pending;

  /// No description provided for @order_status_preparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get order_status_preparing;

  /// No description provided for @order_status_delivering.
  ///
  /// In en, this message translates to:
  /// **'Delivering'**
  String get order_status_delivering;

  /// No description provided for @order_status_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get order_status_completed;

  /// No description provided for @order_status_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get order_status_cancelled;

  /// No description provided for @order_status_rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get order_status_rejected;

  /// No description provided for @order_status_delivery_failed.
  ///
  /// In en, this message translates to:
  /// **'Delivery failed'**
  String get order_status_delivery_failed;

  /// No description provided for @order_step_placed.
  ///
  /// In en, this message translates to:
  /// **'Placed'**
  String get order_step_placed;

  /// No description provided for @order_step_delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get order_step_delivered;

  /// No description provided for @order_failure_cancelled.
  ///
  /// In en, this message translates to:
  /// **'You cancelled this order.'**
  String get order_failure_cancelled;

  /// No description provided for @order_failure_rejected.
  ///
  /// In en, this message translates to:
  /// **'The restaurant could not accept this order.'**
  String get order_failure_rejected;

  /// No description provided for @order_failure_delivery_failed.
  ///
  /// In en, this message translates to:
  /// **'We could not deliver this order.'**
  String get order_failure_delivery_failed;

  /// No description provided for @orders_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your orders'**
  String get orders_load_failed;

  /// No description provided for @order_detail_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this order'**
  String get order_detail_load_failed;

  /// No description provided for @orders_empty_description.
  ///
  /// In en, this message translates to:
  /// **'Orders you place will show up here.'**
  String get orders_empty_description;

  /// No description provided for @orders_group_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get orders_group_today;

  /// No description provided for @orders_group_yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get orders_group_yesterday;

  /// No description provided for @orders_group_earlier.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get orders_group_earlier;

  /// No description provided for @od_summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get od_summary;

  /// No description provided for @od_delivery_and_payment.
  ///
  /// In en, this message translates to:
  /// **'Delivery & payment'**
  String get od_delivery_and_payment;

  /// No description provided for @order_item_count.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String order_item_count(int count);

  /// No description provided for @orders_empty_on_page.
  ///
  /// In en, this message translates to:
  /// **'Nothing here on this page. Try another page.'**
  String get orders_empty_on_page;

  /// No description provided for @home_welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get home_welcome;

  /// No description provided for @home_welcome_user.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String home_welcome_user(String name);

  /// No description provided for @home_tag_all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get home_tag_all;

  /// No description provided for @home_more_tags.
  ///
  /// In en, this message translates to:
  /// **'Show more tags'**
  String get home_more_tags;

  /// No description provided for @home_more_tags_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more tags'**
  String get home_more_tags_failed;

  /// No description provided for @home_more_products_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more products'**
  String get home_more_products_failed;

  /// No description provided for @user_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get user_account;

  /// No description provided for @user_preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get user_preferences;

  /// No description provided for @role_customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get role_customer;

  /// No description provided for @role_staff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get role_staff;

  /// No description provided for @role_admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get role_admin;

  /// No description provided for @email_verified.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get email_verified;

  /// No description provided for @email_not_verified.
  ///
  /// In en, this message translates to:
  /// **'Email not verified'**
  String get email_not_verified;

  /// No description provided for @logout_confirm_title.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logout_confirm_title;

  /// No description provided for @logout_confirm_description.
  ///
  /// In en, this message translates to:
  /// **'You will need to sign in again to use your account.'**
  String get logout_confirm_description;

  /// No description provided for @user_security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get user_security;

  /// No description provided for @verify_email_title.
  ///
  /// In en, this message translates to:
  /// **'Verify email'**
  String get verify_email_title;

  /// No description provided for @verify_email_intro.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a code to the email you log in with.'**
  String get verify_email_intro;

  /// No description provided for @verify_email_send.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get verify_email_send;

  /// No description provided for @verify_email_enter_code.
  ///
  /// In en, this message translates to:
  /// **'Enter the 8-character code from your email.'**
  String get verify_email_enter_code;

  /// No description provided for @verify_email_verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify_email_verify;

  /// No description provided for @verify_email_resend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get verify_email_resend;

  /// No description provided for @verify_email_resend_in.
  ///
  /// In en, this message translates to:
  /// **'Resend code ({seconds}s)'**
  String verify_email_resend_in(int seconds);

  /// No description provided for @verify_email_sent.
  ///
  /// In en, this message translates to:
  /// **'Code sent. Check your email.'**
  String get verify_email_sent;

  /// No description provided for @verify_email_send_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the code'**
  String get verify_email_send_failed;

  /// No description provided for @verify_email_incomplete.
  ///
  /// In en, this message translates to:
  /// **'Enter the whole code'**
  String get verify_email_incomplete;

  /// No description provided for @verify_email_success.
  ///
  /// In en, this message translates to:
  /// **'Email verified'**
  String get verify_email_success;

  /// No description provided for @verify_email_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t verify your email'**
  String get verify_email_failed;

  /// No description provided for @change_password.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get change_password;

  /// No description provided for @current_password.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get current_password;

  /// No description provided for @new_password.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get new_password;

  /// No description provided for @confirm_new_password.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirm_new_password;

  /// No description provided for @password_same_as_current.
  ///
  /// In en, this message translates to:
  /// **'The new password must differ from the current one'**
  String get password_same_as_current;

  /// No description provided for @password_changed.
  ///
  /// In en, this message translates to:
  /// **'Password changed'**
  String get password_changed;

  /// No description provided for @password_change_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change your password'**
  String get password_change_failed;

  /// No description provided for @auth_welcome_back.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get auth_welcome_back;

  /// No description provided for @auth_sign_in_subtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get auth_sign_in_subtitle;

  /// No description provided for @auth_create_account.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get auth_create_account;

  /// No description provided for @auth_email_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get auth_email_hint;

  /// No description provided for @auth_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get auth_password_hint;

  /// No description provided for @auth_confirm_password_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password again'**
  String get auth_confirm_password_hint;

  /// No description provided for @auth_display_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter a display name'**
  String get auth_display_name_hint;

  /// No description provided for @forgot_password_title.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgot_password_title;

  /// No description provided for @forgot_password_intro.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and we\'ll send you a code.'**
  String get forgot_password_intro;

  /// No description provided for @forgot_password_enter_code.
  ///
  /// In en, this message translates to:
  /// **'Enter the 8-character code sent to {email}'**
  String forgot_password_enter_code(String email);

  /// No description provided for @forgot_password_reset.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get forgot_password_reset;

  /// No description provided for @forgot_password_change_email.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get forgot_password_change_email;

  /// No description provided for @forgot_password_success.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Please log in.'**
  String get forgot_password_success;

  /// No description provided for @forgot_password_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reset your password'**
  String get forgot_password_failed;

  /// No description provided for @product_contains.
  ///
  /// In en, this message translates to:
  /// **'Contains: {ingredients}'**
  String product_contains(String ingredients);

  /// No description provided for @product_more_ingredients.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String product_more_ingredients(int count);

  /// No description provided for @product_quantity_range.
  ///
  /// In en, this message translates to:
  /// **'Quantity must be from 1 to {max}'**
  String product_quantity_range(int max);

  /// No description provided for @review_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load reviews'**
  String get review_load_failed;

  /// No description provided for @review_stars.
  ///
  /// In en, this message translates to:
  /// **'{rating} out of 5 stars'**
  String review_stars(int rating);

  /// No description provided for @preview_total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get preview_total;

  /// No description provided for @preview_estimate.
  ///
  /// In en, this message translates to:
  /// **'Estimate'**
  String get preview_estimate;

  /// No description provided for @preview_select_branch.
  ///
  /// In en, this message translates to:
  /// **'Select a branch'**
  String get preview_select_branch;

  /// No description provided for @preview_branch_required.
  ///
  /// In en, this message translates to:
  /// **'Please choose a branch'**
  String get preview_branch_required;

  /// No description provided for @preview_phone_required.
  ///
  /// In en, this message translates to:
  /// **'Please enter a phone number'**
  String get preview_phone_required;

  /// No description provided for @preview_item_unavailable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t be ordered'**
  String get preview_item_unavailable;

  /// No description provided for @preview_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get preview_remove;

  /// No description provided for @preview_no_order_voucher.
  ///
  /// In en, this message translates to:
  /// **'No order voucher'**
  String get preview_no_order_voucher;

  /// No description provided for @preview_no_delivery_voucher.
  ///
  /// In en, this message translates to:
  /// **'No delivery voucher'**
  String get preview_no_delivery_voucher;

  /// No description provided for @preview_fix_items.
  ///
  /// In en, this message translates to:
  /// **'Remove the highlighted items to continue'**
  String get preview_fix_items;

  /// No description provided for @preview_error_address_required.
  ///
  /// In en, this message translates to:
  /// **'Please choose a delivery address'**
  String get preview_error_address_required;

  /// No description provided for @preview_error_out_of_range.
  ///
  /// In en, this message translates to:
  /// **'This address is outside the delivery range'**
  String get preview_error_out_of_range;

  /// No description provided for @preview_error_branch_not_found.
  ///
  /// In en, this message translates to:
  /// **'This branch is no longer available'**
  String get preview_error_branch_not_found;

  /// No description provided for @preview_error_branch_closed.
  ///
  /// In en, this message translates to:
  /// **'This branch is closed'**
  String get preview_error_branch_closed;

  /// No description provided for @preview_error_product_unavailable.
  ///
  /// In en, this message translates to:
  /// **'This product is no longer available'**
  String get preview_error_product_unavailable;

  /// No description provided for @preview_error_invalid_size.
  ///
  /// In en, this message translates to:
  /// **'This size is no longer available'**
  String get preview_error_invalid_size;

  /// No description provided for @preview_error_invalid_option.
  ///
  /// In en, this message translates to:
  /// **'An option is no longer available'**
  String get preview_error_invalid_option;

  /// No description provided for @preview_error_empty_cart.
  ///
  /// In en, this message translates to:
  /// **'There are no items in this order'**
  String get preview_error_empty_cart;

  /// No description provided for @preview_error_invalid_quantity.
  ///
  /// In en, this message translates to:
  /// **'This quantity isn\'t allowed'**
  String get preview_error_invalid_quantity;

  /// No description provided for @preview_error_size_required.
  ///
  /// In en, this message translates to:
  /// **'A size needs to be chosen'**
  String get preview_error_size_required;

  /// No description provided for @preview_error_option_required.
  ///
  /// In en, this message translates to:
  /// **'A required option is missing'**
  String get preview_error_option_required;

  /// No description provided for @preview_error_delivery_fee.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t calculate the delivery fee'**
  String get preview_error_delivery_fee;

  /// No description provided for @preview_error_user_not_found.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find your account'**
  String get preview_error_user_not_found;

  /// No description provided for @preview_error_unknown.
  ///
  /// In en, this message translates to:
  /// **'Something needs attention'**
  String get preview_error_unknown;

  /// No description provided for @preview_voucher_expired.
  ///
  /// In en, this message translates to:
  /// **'This voucher has expired'**
  String get preview_voucher_expired;

  /// No description provided for @preview_voucher_used.
  ///
  /// In en, this message translates to:
  /// **'This voucher was already used'**
  String get preview_voucher_used;

  /// No description provided for @preview_voucher_not_owned.
  ///
  /// In en, this message translates to:
  /// **'This voucher isn\'t in your account'**
  String get preview_voucher_not_owned;

  /// No description provided for @preview_voucher_conflict.
  ///
  /// In en, this message translates to:
  /// **'Can\'t be combined with the other voucher'**
  String get preview_voucher_conflict;

  /// No description provided for @preview_voucher_inactive.
  ///
  /// In en, this message translates to:
  /// **'This voucher is inactive'**
  String get preview_voucher_inactive;

  /// No description provided for @preview_voucher_not_started.
  ///
  /// In en, this message translates to:
  /// **'This voucher isn\'t active yet'**
  String get preview_voucher_not_started;

  /// No description provided for @preview_voucher_wrong_target.
  ///
  /// In en, this message translates to:
  /// **'This order doesn\'t meet the voucher\'s conditions'**
  String get preview_voucher_wrong_target;

  /// No description provided for @preview_voucher_rejected.
  ///
  /// In en, this message translates to:
  /// **'This order doesn\'t meet the voucher\'s conditions'**
  String get preview_voucher_rejected;

  /// No description provided for @preview_delivery_section.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get preview_delivery_section;

  /// No description provided for @preview_delivery_fee.
  ///
  /// In en, this message translates to:
  /// **'Delivery fee'**
  String get preview_delivery_fee;

  /// No description provided for @preview_delivery_fee_pending.
  ///
  /// In en, this message translates to:
  /// **'Choose a branch and address to see it'**
  String get preview_delivery_fee_pending;

  /// No description provided for @preview_branches_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load branches'**
  String get preview_branches_failed;

  /// No description provided for @address_label.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get address_label;

  /// No description provided for @address_search_hint.
  ///
  /// In en, this message translates to:
  /// **'Search for an address'**
  String get address_search_hint;

  /// No description provided for @address_pick_suggestion.
  ///
  /// In en, this message translates to:
  /// **'Choose an address from the list'**
  String get address_pick_suggestion;

  /// No description provided for @address_clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get address_clear;

  /// No description provided for @address_search_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search addresses'**
  String get address_search_failed;

  /// No description provided for @preview_distance.
  ///
  /// In en, this message translates to:
  /// **'Distance: {km} km'**
  String preview_distance(String km);

  /// No description provided for @preview_order_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t place your order. Check your order history before trying again.'**
  String get preview_order_failed;

  /// No description provided for @preview_you_save.
  ///
  /// In en, this message translates to:
  /// **'You save {amount}'**
  String preview_you_save(String amount);

  /// No description provided for @preview_voucher_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t apply this voucher. Please try again later.'**
  String get preview_voucher_failed;

  /// No description provided for @voucher_status_unused.
  ///
  /// In en, this message translates to:
  /// **'Unused'**
  String get voucher_status_unused;

  /// No description provided for @voucher_status_used.
  ///
  /// In en, this message translates to:
  /// **'Used'**
  String get voucher_status_used;

  /// No description provided for @voucher_status_expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get voucher_status_expired;

  /// No description provided for @voucher_valid_until.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}'**
  String voucher_valid_until(String date);

  /// No description provided for @voucher_starts.
  ///
  /// In en, this message translates to:
  /// **'Starts {date}'**
  String voucher_starts(String date);

  /// No description provided for @voucher_copy_code.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get voucher_copy_code;

  /// No description provided for @voucher_code_copied.
  ///
  /// In en, this message translates to:
  /// **'Code copied'**
  String get voucher_code_copied;

  /// No description provided for @voucher_code_required.
  ///
  /// In en, this message translates to:
  /// **'Enter a voucher code'**
  String get voucher_code_required;

  /// No description provided for @voucher_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your vouchers'**
  String get voucher_load_failed;

  /// No description provided for @voucher_empty_unused.
  ///
  /// In en, this message translates to:
  /// **'No unused vouchers'**
  String get voucher_empty_unused;

  /// No description provided for @voucher_empty_used.
  ///
  /// In en, this message translates to:
  /// **'No used vouchers'**
  String get voucher_empty_used;

  /// No description provided for @gender_male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get gender_male;

  /// No description provided for @gender_female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get gender_female;

  /// No description provided for @gender_other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get gender_other;

  /// No description provided for @language_system.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get language_system;

  /// No description provided for @delete_address.
  ///
  /// In en, this message translates to:
  /// **'Delete address'**
  String get delete_address;

  /// No description provided for @staff_tab_new.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get staff_tab_new;

  /// No description provided for @staff_tab_in_progress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get staff_tab_in_progress;

  /// No description provided for @staff_tab_done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get staff_tab_done;

  /// No description provided for @staff_tab_closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get staff_tab_closed;

  /// No description provided for @staff_refresh_in.
  ///
  /// In en, this message translates to:
  /// **'Refreshing in {seconds}s'**
  String staff_refresh_in(int seconds);

  /// No description provided for @staff_refreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing...'**
  String get staff_refreshing;

  /// No description provided for @staff_default_name.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staff_default_name;

  /// No description provided for @staff_action_reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get staff_action_reject;

  /// No description provided for @staff_action_prepare.
  ///
  /// In en, this message translates to:
  /// **'Prepare'**
  String get staff_action_prepare;

  /// No description provided for @staff_action_deliver.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get staff_action_deliver;

  /// No description provided for @staff_action_delivery_failed.
  ///
  /// In en, this message translates to:
  /// **'Delivery failed'**
  String get staff_action_delivery_failed;

  /// No description provided for @staff_action_delivery_success.
  ///
  /// In en, this message translates to:
  /// **'Delivery success'**
  String get staff_action_delivery_success;

  /// No description provided for @staff_confirm_reject_title.
  ///
  /// In en, this message translates to:
  /// **'Reject this order?'**
  String get staff_confirm_reject_title;

  /// No description provided for @staff_confirm_delivery_failed_title.
  ///
  /// In en, this message translates to:
  /// **'Mark delivery as failed?'**
  String get staff_confirm_delivery_failed_title;

  /// No description provided for @staff_confirm_delivery_success_title.
  ///
  /// In en, this message translates to:
  /// **'Mark order as delivered?'**
  String get staff_confirm_delivery_success_title;

  /// No description provided for @staff_confirm_description.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get staff_confirm_description;

  /// No description provided for @staff_status_update_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the order status'**
  String get staff_status_update_failed;

  /// No description provided for @staff_shortage_warning.
  ///
  /// In en, this message translates to:
  /// **'Can\'t prepare: some items are short of ingredients.'**
  String get staff_shortage_warning;

  /// No description provided for @staff_missing_ingredients.
  ///
  /// In en, this message translates to:
  /// **'Missing: {ingredients}'**
  String staff_missing_ingredients(String ingredients);

  /// No description provided for @staff_not_enough_ingredients.
  ///
  /// In en, this message translates to:
  /// **'Not enough ingredients'**
  String get staff_not_enough_ingredients;

  /// No description provided for @staff_item_note.
  ///
  /// In en, this message translates to:
  /// **'Note: {note}'**
  String staff_item_note(String note);

  /// No description provided for @staff_no_order_voucher.
  ///
  /// In en, this message translates to:
  /// **'No order voucher'**
  String get staff_no_order_voucher;

  /// No description provided for @staff_no_delivery_voucher.
  ///
  /// In en, this message translates to:
  /// **'No delivery voucher'**
  String get staff_no_delivery_voucher;

  /// No description provided for @staff_failure_cancelled.
  ///
  /// In en, this message translates to:
  /// **'The customer cancelled this order.'**
  String get staff_failure_cancelled;

  /// No description provided for @staff_failure_rejected.
  ///
  /// In en, this message translates to:
  /// **'This order was rejected.'**
  String get staff_failure_rejected;

  /// No description provided for @staff_failure_delivery_failed.
  ///
  /// In en, this message translates to:
  /// **'Delivery of this order failed.'**
  String get staff_failure_delivery_failed;

  /// No description provided for @staff_total_discount.
  ///
  /// In en, this message translates to:
  /// **'Total discount'**
  String get staff_total_discount;

  /// No description provided for @staff_refund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get staff_refund;

  /// No description provided for @staff_refund_required.
  ///
  /// In en, this message translates to:
  /// **'Refund required'**
  String get staff_refund_required;

  /// No description provided for @staff_refund_not_required.
  ///
  /// In en, this message translates to:
  /// **'Not required'**
  String get staff_refund_not_required;

  /// No description provided for @staff_pay_cod.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get staff_pay_cod;

  /// No description provided for @staff_payment_updated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get staff_payment_updated;

  /// No description provided for @staff_copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get staff_copy;

  /// No description provided for @staff_copied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get staff_copied;

  /// No description provided for @stats_pick_range.
  ///
  /// In en, this message translates to:
  /// **'Pick a date range'**
  String get stats_pick_range;

  /// No description provided for @stats_revenue.
  ///
  /// In en, this message translates to:
  /// **'Revenue'**
  String get stats_revenue;

  /// No description provided for @stats_completed_orders.
  ///
  /// In en, this message translates to:
  /// **'Completed orders'**
  String get stats_completed_orders;

  /// No description provided for @stats_cancelled_orders.
  ///
  /// In en, this message translates to:
  /// **'Cancelled orders'**
  String get stats_cancelled_orders;

  /// No description provided for @stats_cancel_rate.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of finished orders'**
  String stats_cancel_rate(int percent);

  /// No description provided for @stats_items_sold.
  ///
  /// In en, this message translates to:
  /// **'Items sold'**
  String get stats_items_sold;

  /// No description provided for @stats_average_order.
  ///
  /// In en, this message translates to:
  /// **'Average order'**
  String get stats_average_order;

  /// No description provided for @stats_top_products.
  ///
  /// In en, this message translates to:
  /// **'Top products'**
  String get stats_top_products;

  /// No description provided for @stats_best_branch.
  ///
  /// In en, this message translates to:
  /// **'Best branch'**
  String get stats_best_branch;

  /// No description provided for @stats_no_orders.
  ///
  /// In en, this message translates to:
  /// **'No completed or cancelled orders in this period'**
  String get stats_no_orders;

  /// No description provided for @stats_load_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not load statistics'**
  String get stats_load_failed;

  /// No description provided for @filter_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get filter_search;

  /// No description provided for @filter_search_name.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get filter_search_name;

  /// No description provided for @filter_all_tags.
  ///
  /// In en, this message translates to:
  /// **'All tags'**
  String get filter_all_tags;

  /// No description provided for @filter_all_branches.
  ///
  /// In en, this message translates to:
  /// **'All branches'**
  String get filter_all_branches;

  /// No description provided for @branch_load_more_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load more branches'**
  String get branch_load_more_failed;

  /// No description provided for @filter_load_more.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get filter_load_more;

  /// No description provided for @inactive2.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive2;

  /// No description provided for @create_step_images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get create_step_images;

  /// No description provided for @create_step_options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get create_step_options;

  /// No description provided for @create_step_sizes.
  ///
  /// In en, this message translates to:
  /// **'Sizes'**
  String get create_step_sizes;

  /// No description provided for @create_step_review.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get create_step_review;

  /// No description provided for @create_submit.
  ///
  /// In en, this message translates to:
  /// **'Create product'**
  String get create_submit;

  /// No description provided for @create_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the product'**
  String get create_failed;

  /// No description provided for @create_name_required.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get create_name_required;

  /// No description provided for @create_price_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price'**
  String get create_price_invalid;

  /// No description provided for @create_price_digits_only.
  ///
  /// In en, this message translates to:
  /// **'Use digits only, without . or ,'**
  String get create_price_digits_only;

  /// No description provided for @create_additional_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 or a positive number'**
  String get create_additional_invalid;

  /// No description provided for @create_option_name_required.
  ///
  /// In en, this message translates to:
  /// **'Option name is required'**
  String get create_option_name_required;

  /// No description provided for @create_item_name_required.
  ///
  /// In en, this message translates to:
  /// **'Item name is required'**
  String get create_item_name_required;

  /// No description provided for @create_size_name_required.
  ///
  /// In en, this message translates to:
  /// **'Size name is required'**
  String get create_size_name_required;

  /// No description provided for @create_pick_ingredient.
  ///
  /// In en, this message translates to:
  /// **'Pick an ingredient'**
  String get create_pick_ingredient;

  /// No description provided for @create_quantity_invalid.
  ///
  /// In en, this message translates to:
  /// **'Must be > 0'**
  String get create_quantity_invalid;

  /// No description provided for @create_no_options_hint.
  ///
  /// In en, this message translates to:
  /// **'No options yet. Options are optional, e.g. \"Spice level\" or \"Extra sauce\".'**
  String get create_no_options_hint;

  /// No description provided for @create_no_sizes_hint.
  ///
  /// In en, this message translates to:
  /// **'No sizes yet. Add sizes like Small, Medium, Large with an extra price and the ingredients each one uses.'**
  String get create_no_sizes_hint;

  /// No description provided for @create_no_tags.
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get create_no_tags;

  /// No description provided for @create_no_ingredients.
  ///
  /// In en, this message translates to:
  /// **'No ingredients to choose from yet.'**
  String get create_no_ingredients;

  /// No description provided for @create_thumbnail.
  ///
  /// In en, this message translates to:
  /// **'Thumbnail'**
  String get create_thumbnail;

  /// No description provided for @create_discard_title.
  ///
  /// In en, this message translates to:
  /// **'Discard this product?'**
  String get create_discard_title;

  /// No description provided for @create_discard_body.
  ///
  /// In en, this message translates to:
  /// **'What you\'ve entered will be lost.'**
  String get create_discard_body;

  /// No description provided for @create_keep_editing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get create_keep_editing;

  /// No description provided for @create_discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get create_discard;

  /// No description provided for @create_remove_option_title.
  ///
  /// In en, this message translates to:
  /// **'Remove this option?'**
  String get create_remove_option_title;

  /// No description provided for @create_remove_option_body.
  ///
  /// In en, this message translates to:
  /// **'The option and its items will be removed.'**
  String get create_remove_option_body;

  /// No description provided for @create_remove_size_title.
  ///
  /// In en, this message translates to:
  /// **'Remove this size?'**
  String get create_remove_size_title;

  /// No description provided for @create_remove_size_body.
  ///
  /// In en, this message translates to:
  /// **'The size and its ingredients will be removed.'**
  String get create_remove_size_body;

  /// No description provided for @create_remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get create_remove;

  /// No description provided for @create_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get create_next;

  /// No description provided for @create_pick_tags.
  ///
  /// In en, this message translates to:
  /// **'Select tags'**
  String get create_pick_tags;

  /// No description provided for @create_option_items.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get create_option_items;

  /// No description provided for @image_limit_skipped.
  ///
  /// In en, this message translates to:
  /// **'Image limit is {max}. Skipped: {skipped}.'**
  String image_limit_skipped(int max, int skipped);

  /// No description provided for @create_more_ingredients_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not load more ingredients'**
  String get create_more_ingredients_failed;

  /// No description provided for @productUpdated.
  ///
  /// In en, this message translates to:
  /// **'Product updated'**
  String get productUpdated;

  /// No description provided for @tag_create_title.
  ///
  /// In en, this message translates to:
  /// **'Create tag'**
  String get tag_create_title;

  /// No description provided for @tag_update_title.
  ///
  /// In en, this message translates to:
  /// **'Update tag'**
  String get tag_update_title;

  /// No description provided for @tag_name_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter tag name...'**
  String get tag_name_hint;

  /// No description provided for @tag_name_required.
  ///
  /// In en, this message translates to:
  /// **'Tag name can not be empty'**
  String get tag_name_required;

  /// No description provided for @tag_create_submit.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get tag_create_submit;

  /// No description provided for @tag_update_submit.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get tag_update_submit;

  /// No description provided for @tag_created.
  ///
  /// In en, this message translates to:
  /// **'Tag created'**
  String get tag_created;

  /// No description provided for @tag_updated.
  ///
  /// In en, this message translates to:
  /// **'Tag updated'**
  String get tag_updated;

  /// No description provided for @tag_create_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not create the tag'**
  String get tag_create_failed;

  /// No description provided for @tag_update_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not update the tag'**
  String get tag_update_failed;

  /// No description provided for @edit_failed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the changes'**
  String get edit_failed;

  /// No description provided for @edit_discard_title.
  ///
  /// In en, this message translates to:
  /// **'Discard your changes?'**
  String get edit_discard_title;

  /// No description provided for @edit_discard_body.
  ///
  /// In en, this message translates to:
  /// **'Your changes have not been saved.'**
  String get edit_discard_body;

  /// No description provided for @editProductSection.
  ///
  /// In en, this message translates to:
  /// **'Edit · {value}'**
  String editProductSection(String value);

  /// No description provided for @branch_create_title.
  ///
  /// In en, this message translates to:
  /// **'New branch'**
  String get branch_create_title;

  /// No description provided for @branch_update_title.
  ///
  /// In en, this message translates to:
  /// **'Edit branch'**
  String get branch_update_title;

  /// No description provided for @branch_created.
  ///
  /// In en, this message translates to:
  /// **'Branch created'**
  String get branch_created;

  /// No description provided for @branch_updated.
  ///
  /// In en, this message translates to:
  /// **'Branch updated'**
  String get branch_updated;

  /// No description provided for @branch_save_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the branch'**
  String get branch_save_failed;

  /// No description provided for @branch_address_too_long.
  ///
  /// In en, this message translates to:
  /// **'Address is over 255 characters'**
  String get branch_address_too_long;

  /// No description provided for @ingredient_create_title.
  ///
  /// In en, this message translates to:
  /// **'Create ingredient'**
  String get ingredient_create_title;

  /// No description provided for @ingredient_update_title.
  ///
  /// In en, this message translates to:
  /// **'Edit ingredient'**
  String get ingredient_update_title;

  /// No description provided for @ingredient_create_submit.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get ingredient_create_submit;

  /// No description provided for @ingredient_update_submit.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get ingredient_update_submit;

  /// No description provided for @ingredient_created.
  ///
  /// In en, this message translates to:
  /// **'Ingredient created'**
  String get ingredient_created;

  /// No description provided for @ingredient_updated.
  ///
  /// In en, this message translates to:
  /// **'Ingredient updated'**
  String get ingredient_updated;

  /// No description provided for @ingredient_create_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the ingredient'**
  String get ingredient_create_failed;

  /// No description provided for @ingredient_update_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the ingredient'**
  String get ingredient_update_failed;

  /// No description provided for @ingredient_name_required.
  ///
  /// In en, this message translates to:
  /// **'Ingredient name can not be empty'**
  String get ingredient_name_required;

  /// No description provided for @ingredient_name_too_long.
  ///
  /// In en, this message translates to:
  /// **'Name is over 255 characters'**
  String get ingredient_name_too_long;

  /// No description provided for @ingredient_description_too_long.
  ///
  /// In en, this message translates to:
  /// **'Description is over 255 characters'**
  String get ingredient_description_too_long;

  /// No description provided for @ingredient_unit_required.
  ///
  /// In en, this message translates to:
  /// **'Unit can not be empty'**
  String get ingredient_unit_required;

  /// No description provided for @ingredient_unit_too_long.
  ///
  /// In en, this message translates to:
  /// **'Unit is over 50 characters'**
  String get ingredient_unit_too_long;

  /// No description provided for @voucher_status_scheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get voucher_status_scheduled;

  /// No description provided for @voucher_type_fixed_off_order.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount off order'**
  String get voucher_type_fixed_off_order;

  /// No description provided for @voucher_type_percentage_off_order.
  ///
  /// In en, this message translates to:
  /// **'Percentage off order'**
  String get voucher_type_percentage_off_order;

  /// No description provided for @voucher_type_delivery_flat_under_km.
  ///
  /// In en, this message translates to:
  /// **'Delivery discount by distance'**
  String get voucher_type_delivery_flat_under_km;

  /// No description provided for @voucher_target_order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get voucher_target_order;

  /// No description provided for @voucher_target_delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get voucher_target_delivery;

  /// No description provided for @voucher_name_required.
  ///
  /// In en, this message translates to:
  /// **'Enter a voucher name'**
  String get voucher_name_required;

  /// No description provided for @voucher_text_too_long.
  ///
  /// In en, this message translates to:
  /// **'Use 255 characters or fewer'**
  String get voucher_text_too_long;

  /// No description provided for @voucher_max_claim_required.
  ///
  /// In en, this message translates to:
  /// **'Enter the max claim'**
  String get voucher_max_claim_required;

  /// No description provided for @voucher_max_claim_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number greater than 0'**
  String get voucher_max_claim_invalid;

  /// No description provided for @voucher_dates_required.
  ///
  /// In en, this message translates to:
  /// **'Select both a start and an end date'**
  String get voucher_dates_required;

  /// No description provided for @voucher_type_required.
  ///
  /// In en, this message translates to:
  /// **'Select a voucher type'**
  String get voucher_type_required;

  /// No description provided for @voucher_value_required.
  ///
  /// In en, this message translates to:
  /// **'Enter a value'**
  String get voucher_value_required;

  /// No description provided for @voucher_value_invalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get voucher_value_invalid;

  /// No description provided for @voucher_distance_range.
  ///
  /// In en, this message translates to:
  /// **'Distance must be above 0 and at most 20'**
  String get voucher_distance_range;

  /// No description provided for @voucher_discount_positive.
  ///
  /// In en, this message translates to:
  /// **'Discount must be greater than 0'**
  String get voucher_discount_positive;

  /// No description provided for @voucher_percentage_range.
  ///
  /// In en, this message translates to:
  /// **'Percentage must be above 0 and at most 100'**
  String get voucher_percentage_range;

  /// No description provided for @voucher_switch_tooltip.
  ///
  /// In en, this message translates to:
  /// **'Turn voucher on or off'**
  String get voucher_switch_tooltip;

  /// No description provided for @voucher_switched_on.
  ///
  /// In en, this message translates to:
  /// **'Voucher switched on'**
  String get voucher_switched_on;

  /// No description provided for @voucher_switched_off.
  ///
  /// In en, this message translates to:
  /// **'Voucher switched off'**
  String get voucher_switched_off;

  /// No description provided for @voucher_switch_failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the voucher status'**
  String get voucher_switch_failed;

  /// No description provided for @api_error_validation_failed.
  ///
  /// In en, this message translates to:
  /// **'Please check the information you entered'**
  String get api_error_validation_failed;

  /// No description provided for @api_error_malformed_request.
  ///
  /// In en, this message translates to:
  /// **'The request couldn\'t be read'**
  String get api_error_malformed_request;

  /// No description provided for @api_error_sign_in_required.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to continue'**
  String get api_error_sign_in_required;

  /// No description provided for @api_error_access_denied.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do this'**
  String get api_error_access_denied;

  /// No description provided for @api_error_endpoint_not_found.
  ///
  /// In en, this message translates to:
  /// **'This feature isn\'t available right now'**
  String get api_error_endpoint_not_found;

  /// No description provided for @api_error_method_not_allowed.
  ///
  /// In en, this message translates to:
  /// **'This feature isn\'t available right now'**
  String get api_error_method_not_allowed;

  /// No description provided for @api_error_internal_error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get api_error_internal_error;

  /// No description provided for @api_error_field_required.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String api_error_field_required(Object field);

  /// No description provided for @api_error_field_too_long.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at most {max} characters'**
  String api_error_field_too_long(Object field, Object max);

  /// No description provided for @api_error_value_must_be_positive.
  ///
  /// In en, this message translates to:
  /// **'{field} must be greater than 0'**
  String api_error_value_must_be_positive(Object field);

  /// No description provided for @api_error_invalid_date_range.
  ///
  /// In en, this message translates to:
  /// **'The start date must be before the end date'**
  String get api_error_invalid_date_range;

  /// No description provided for @api_error_date_in_past.
  ///
  /// In en, this message translates to:
  /// **'{field} must be in the future'**
  String api_error_date_in_past(Object field);

  /// No description provided for @api_error_invalid_credentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password'**
  String get api_error_invalid_credentials;

  /// No description provided for @api_error_account_disabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled'**
  String get api_error_account_disabled;

  /// No description provided for @api_error_invalid_refresh_token.
  ///
  /// In en, this message translates to:
  /// **'Your session has ended. Please sign in again'**
  String get api_error_invalid_refresh_token;

  /// No description provided for @api_error_refresh_token_expired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again'**
  String get api_error_refresh_token_expired;

  /// No description provided for @api_error_email_already_exists.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered'**
  String get api_error_email_already_exists;

  /// No description provided for @api_error_email_not_found.
  ///
  /// In en, this message translates to:
  /// **'No account uses this email'**
  String get api_error_email_not_found;

  /// No description provided for @api_error_email_not_verified.
  ///
  /// In en, this message translates to:
  /// **'This email hasn\'t been verified'**
  String get api_error_email_not_verified;

  /// No description provided for @api_error_local_credential_not_found.
  ///
  /// In en, this message translates to:
  /// **'This account has no password sign-in'**
  String get api_error_local_credential_not_found;

  /// No description provided for @api_error_incorrect_old_password.
  ///
  /// In en, this message translates to:
  /// **'The current password is wrong'**
  String get api_error_incorrect_old_password;

  /// No description provided for @api_error_otp_invalid.
  ///
  /// In en, this message translates to:
  /// **'The code is not valid'**
  String get api_error_otp_invalid;

  /// No description provided for @api_error_otp_expired.
  ///
  /// In en, this message translates to:
  /// **'The code has expired'**
  String get api_error_otp_expired;

  /// No description provided for @api_error_user_not_found.
  ///
  /// In en, this message translates to:
  /// **'Account not found'**
  String get api_error_user_not_found;

  /// No description provided for @api_error_staff_not_found.
  ///
  /// In en, this message translates to:
  /// **'Staff member not found'**
  String get api_error_staff_not_found;

  /// No description provided for @api_error_address_not_found.
  ///
  /// In en, this message translates to:
  /// **'Address not found'**
  String get api_error_address_not_found;

  /// No description provided for @api_error_branch_not_found.
  ///
  /// In en, this message translates to:
  /// **'Branch not found'**
  String get api_error_branch_not_found;

  /// No description provided for @api_error_ingredient_not_found.
  ///
  /// In en, this message translates to:
  /// **'Ingredient not found'**
  String get api_error_ingredient_not_found;

  /// No description provided for @api_error_product_not_found.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get api_error_product_not_found;

  /// No description provided for @api_error_tag_not_found.
  ///
  /// In en, this message translates to:
  /// **'Tag not found'**
  String get api_error_tag_not_found;

  /// No description provided for @api_error_order_not_found.
  ///
  /// In en, this message translates to:
  /// **'Order not found'**
  String get api_error_order_not_found;

  /// No description provided for @api_error_order_item_not_found.
  ///
  /// In en, this message translates to:
  /// **'Some items in this order weren\'t found'**
  String get api_error_order_item_not_found;

  /// No description provided for @api_error_complaint_not_found.
  ///
  /// In en, this message translates to:
  /// **'Complaint not found'**
  String get api_error_complaint_not_found;

  /// No description provided for @api_error_upload_not_found.
  ///
  /// In en, this message translates to:
  /// **'The uploaded file wasn\'t found'**
  String get api_error_upload_not_found;

  /// No description provided for @api_error_voucher_not_found.
  ///
  /// In en, this message translates to:
  /// **'Voucher not found'**
  String get api_error_voucher_not_found;

  /// No description provided for @api_error_ingredient_already_exists.
  ///
  /// In en, this message translates to:
  /// **'This ingredient already exists'**
  String get api_error_ingredient_already_exists;

  /// No description provided for @api_error_insufficient_stock.
  ///
  /// In en, this message translates to:
  /// **'Not enough ingredient in stock'**
  String get api_error_insufficient_stock;

  /// No description provided for @api_error_tag_already_exists.
  ///
  /// In en, this message translates to:
  /// **'This tag already exists'**
  String get api_error_tag_already_exists;

  /// No description provided for @api_error_excluded_branches_required.
  ///
  /// In en, this message translates to:
  /// **'Choose the branches that don\'t have this item'**
  String get api_error_excluded_branches_required;

  /// No description provided for @api_error_date_range_required.
  ///
  /// In en, this message translates to:
  /// **'Choose both a start and an end date'**
  String get api_error_date_range_required;

  /// No description provided for @api_error_order_not_ready.
  ///
  /// In en, this message translates to:
  /// **'This order can\'t be placed yet. Please check it again'**
  String get api_error_order_not_ready;

  /// No description provided for @api_error_order_cannot_be_cancelled.
  ///
  /// In en, this message translates to:
  /// **'This order can no longer be cancelled'**
  String get api_error_order_cannot_be_cancelled;

  /// No description provided for @api_error_order_status_change_not_allowed.
  ///
  /// In en, this message translates to:
  /// **'The order can\'t be moved to this status'**
  String get api_error_order_status_change_not_allowed;

  /// No description provided for @api_error_order_not_paid.
  ///
  /// In en, this message translates to:
  /// **'This order hasn\'t been paid yet'**
  String get api_error_order_not_paid;

  /// No description provided for @api_error_complaint_window_closed.
  ///
  /// In en, this message translates to:
  /// **'Complaints can only be made within 24 hours of ordering'**
  String get api_error_complaint_window_closed;

  /// No description provided for @api_error_review_empty.
  ///
  /// In en, this message translates to:
  /// **'There is no review to post'**
  String get api_error_review_empty;

  /// No description provided for @api_error_review_duplicate_item.
  ///
  /// In en, this message translates to:
  /// **'An item was reviewed more than once'**
  String get api_error_review_duplicate_item;

  /// No description provided for @api_error_review_rating_out_of_range.
  ///
  /// In en, this message translates to:
  /// **'Rating must be from {min} to {max}'**
  String api_error_review_rating_out_of_range(Object max, Object min);

  /// No description provided for @api_error_review_order_not_completed.
  ///
  /// In en, this message translates to:
  /// **'Only completed orders can be reviewed'**
  String get api_error_review_order_not_completed;

  /// No description provided for @api_error_review_already_posted.
  ///
  /// In en, this message translates to:
  /// **'You have already reviewed some of these items'**
  String get api_error_review_already_posted;

  /// No description provided for @api_error_unsupported_image_type.
  ///
  /// In en, this message translates to:
  /// **'{fileName} isn\'t a supported image type'**
  String api_error_unsupported_image_type(Object fileName);

  /// No description provided for @api_error_file_too_large.
  ///
  /// In en, this message translates to:
  /// **'{fileName} is larger than {maxMb} MB'**
  String api_error_file_too_large(Object fileName, Object maxMb);

  /// No description provided for @api_error_upload_not_owned.
  ///
  /// In en, this message translates to:
  /// **'This upload belongs to someone else'**
  String get api_error_upload_not_owned;

  /// No description provided for @api_error_nothing_to_update.
  ///
  /// In en, this message translates to:
  /// **'There is nothing to update'**
  String get api_error_nothing_to_update;

  /// No description provided for @api_error_invalid_status.
  ///
  /// In en, this message translates to:
  /// **'This status isn\'t valid'**
  String get api_error_invalid_status;

  /// No description provided for @api_error_voucher_code_already_exists.
  ///
  /// In en, this message translates to:
  /// **'This voucher code already exists'**
  String get api_error_voucher_code_already_exists;

  /// No description provided for @api_error_voucher_already_claimed.
  ///
  /// In en, this message translates to:
  /// **'You already have this voucher'**
  String get api_error_voucher_already_claimed;

  /// No description provided for @api_error_voucher_claim_limit_reached.
  ///
  /// In en, this message translates to:
  /// **'This voucher has been fully claimed'**
  String get api_error_voucher_claim_limit_reached;

  /// No description provided for @api_error_voucher_expired.
  ///
  /// In en, this message translates to:
  /// **'This voucher has expired'**
  String get api_error_voucher_expired;

  /// No description provided for @api_error_voucher_inactive.
  ///
  /// In en, this message translates to:
  /// **'This voucher isn\'t active'**
  String get api_error_voucher_inactive;

  /// No description provided for @api_error_voucher_not_owned.
  ///
  /// In en, this message translates to:
  /// **'This voucher isn\'t yours'**
  String get api_error_voucher_not_owned;

  /// No description provided for @api_error_voucher_not_usable.
  ///
  /// In en, this message translates to:
  /// **'This voucher can\'t be used'**
  String get api_error_voucher_not_usable;

  /// No description provided for @api_error_unsupported_voucher_type.
  ///
  /// In en, this message translates to:
  /// **'This voucher type isn\'t supported'**
  String get api_error_unsupported_voucher_type;

  /// No description provided for @api_error_voucher_target_mismatch.
  ///
  /// In en, this message translates to:
  /// **'The target doesn\'t match the voucher type'**
  String get api_error_voucher_target_mismatch;

  /// No description provided for @api_error_invalid_voucher_params.
  ///
  /// In en, this message translates to:
  /// **'The voucher settings aren\'t valid'**
  String get api_error_invalid_voucher_params;

  /// No description provided for @api_field_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get api_field_email;

  /// No description provided for @api_field_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get api_field_password;

  /// No description provided for @api_field_oldPass.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get api_field_oldPass;

  /// No description provided for @api_field_newPass.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get api_field_newPass;

  /// No description provided for @api_field_displayName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get api_field_displayName;

  /// No description provided for @api_field_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get api_field_phone;

  /// No description provided for @api_field_gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get api_field_gender;

  /// No description provided for @api_field_name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get api_field_name;

  /// No description provided for @api_field_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get api_field_description;

  /// No description provided for @api_field_address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get api_field_address;

  /// No description provided for @api_field_longitude.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get api_field_longitude;

  /// No description provided for @api_field_latitude.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get api_field_latitude;

  /// No description provided for @api_field_unit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get api_field_unit;

  /// No description provided for @api_field_quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get api_field_quantity;

  /// No description provided for @api_field_amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get api_field_amount;

  /// No description provided for @api_field_unitPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get api_field_unitPrice;

  /// No description provided for @api_field_tagIds.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get api_field_tagIds;

  /// No description provided for @api_field_images.
  ///
  /// In en, this message translates to:
  /// **'Images'**
  String get api_field_images;

  /// No description provided for @api_field_code.
  ///
  /// In en, this message translates to:
  /// **'Voucher code'**
  String get api_field_code;

  /// No description provided for @api_field_voucherName.
  ///
  /// In en, this message translates to:
  /// **'Voucher name'**
  String get api_field_voucherName;

  /// No description provided for @api_field_maxClaim.
  ///
  /// In en, this message translates to:
  /// **'Max claim'**
  String get api_field_maxClaim;

  /// No description provided for @api_field_startAt.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get api_field_startAt;

  /// No description provided for @api_field_endAt.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get api_field_endAt;

  /// No description provided for @api_field_comment.
  ///
  /// In en, this message translates to:
  /// **'Comment'**
  String get api_field_comment;

  /// No description provided for @api_field_orderItemId.
  ///
  /// In en, this message translates to:
  /// **'Order item'**
  String get api_field_orderItemId;

  /// No description provided for @api_field_fromLastDays.
  ///
  /// In en, this message translates to:
  /// **'Number of days'**
  String get api_field_fromLastDays;

  /// No description provided for @api_error_network.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the server. Check your connection'**
  String get api_error_network;

  /// No description provided for @api_field_unknown.
  ///
  /// In en, this message translates to:
  /// **'This field'**
  String get api_field_unknown;

  /// No description provided for @api_rule_required.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String api_rule_required(Object field);

  /// No description provided for @api_rule_email.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get api_rule_email;

  /// No description provided for @api_rule_size.
  ///
  /// In en, this message translates to:
  /// **'{field} must be {min} to {max} characters'**
  String api_rule_size(Object field, Object max, Object min);

  /// No description provided for @api_rule_max_length.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at most {max} characters'**
  String api_rule_max_length(Object field, Object max);

  /// No description provided for @api_rule_min.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at least {value}'**
  String api_rule_min(Object field, Object value);

  /// No description provided for @api_rule_max.
  ///
  /// In en, this message translates to:
  /// **'{field} must be at most {value}'**
  String api_rule_max(Object field, Object value);

  /// No description provided for @api_rule_positive.
  ///
  /// In en, this message translates to:
  /// **'{field} must be greater than 0'**
  String api_rule_positive(Object field);

  /// No description provided for @api_rule_invalid.
  ///
  /// In en, this message translates to:
  /// **'{field} isn\'t valid'**
  String api_rule_invalid(Object field);

  /// No description provided for @voucher_other_order_selected.
  ///
  /// In en, this message translates to:
  /// **'Another order voucher is selected'**
  String get voucher_other_order_selected;

  /// No description provided for @voucher_other_delivery_selected.
  ///
  /// In en, this message translates to:
  /// **'Another delivery voucher is selected'**
  String get voucher_other_delivery_selected;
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
