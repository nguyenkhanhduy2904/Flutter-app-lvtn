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

  @override
  String get noAddressesFound => 'No addresses found.';

  @override
  String get donTHaveAn => 'Don\'t have an account?';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get loginWithGoogle => 'Login with Google';

  @override
  String get alreadyHaveAnAccount => 'Already have an account?';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get passwordAndConfirmedPassword =>
      'Password and Confirmed password are not the same';

  @override
  String get address => 'Address';

  @override
  String get longitude => 'Longitude';

  @override
  String get latitude => 'Latitude';

  @override
  String get changeProductAvailability => 'Change product availability';

  @override
  String get leaveOffToKeep =>
      'Leave off to keep the current products as they are';

  @override
  String get productAvailability => 'Product availability';

  @override
  String get allProducts => 'All products';

  @override
  String get allProductsExcept => 'All products except...';

  @override
  String get chooseTheProductsThis =>
      'Choose the products this branch does not sell';

  @override
  String get excludedProducts => 'Excluded products';

  @override
  String get yourCart => 'Your cart';

  @override
  String get yourCartIsEmpty => 'Your cart is empty';

  @override
  String get cartAddNote => 'Add note';

  @override
  String get cartBrowseMenu => 'Browse menu';

  @override
  String get cartSubtotalHint => 'Before delivery fee and discounts';

  @override
  String get proceedToCheckout => 'Proceed to checkout';

  @override
  String get active => 'ACTIVE';

  @override
  String get inactive => 'INACTIVE';

  @override
  String get ingredientName => 'Ingredient Name';

  @override
  String get ingredientDescription => 'Ingredient Description';

  @override
  String get ingredientUnit => 'Ingredient Unit';

  @override
  String get description => 'Description';

  @override
  String get active2 => 'Active';

  @override
  String get ingredients => 'Ingredients';

  @override
  String get orderSuccessfullyCancelled => 'Order successfully cancelled';

  @override
  String get couldNotCancelOrder => 'Could not cancel order';

  @override
  String order(String orderId) {
    return 'Order $orderId';
  }

  @override
  String get info => 'Info';

  @override
  String deliveryTo(String address) {
    return 'Delivery to: $address';
  }

  @override
  String contactPhone(String contactPhone) {
    return 'Contact phone: $contactPhone';
  }

  @override
  String forText(String contactName) {
    return 'For: $contactName';
  }

  @override
  String get items => 'Items';

  @override
  String get pricing => 'Pricing:';

  @override
  String total(String priceBeforeDiscount) {
    return 'Total: $priceBeforeDiscount';
  }

  @override
  String orderDiscount(String orderDiscount) {
    return 'Order Discount: $orderDiscount';
  }

  @override
  String deliveryFee(String deliveryFee) {
    return 'Delivery Fee: $deliveryFee';
  }

  @override
  String deliveryDiscount(String deliveryDiscount) {
    return 'Delivery Discount: $deliveryDiscount';
  }

  @override
  String finalPrice(String finalPrice) {
    return 'Final price: $finalPrice';
  }

  @override
  String get payment => 'Payment';

  @override
  String paymentMethod(String name) {
    return 'Payment Method: $name';
  }

  @override
  String status2(String name) {
    return 'Status: $name';
  }

  @override
  String get cancelOrder => 'Cancel Order';

  @override
  String get areYouSureYou => 'Are you sure you want to cancel this order?';

  @override
  String get thisActionCanNot =>
      'This action can not be undone. Your order will be cancelled.';

  @override
  String get keepOrder => 'Keep order';

  @override
  String get cancelOrder2 => 'Cancel order';

  @override
  String get orderHistory => 'Order History';

  @override
  String createOrderSuccessOrder(String orderId) {
    return 'Create Order success, order id: $orderId';
  }

  @override
  String get preview => 'Preview';

  @override
  String get chooseVouchers => 'Choose vouchers';

  @override
  String get placeOrder => 'Place order';

  @override
  String get paymentMethod2 => 'Payment method:';

  @override
  String get errorLoadingPreviewOrder => 'Error loading preview order';

  @override
  String get unitPrice => 'Unit price';

  @override
  String get tags => 'Tags';

  @override
  String get addOption => 'Add option';

  @override
  String get option => 'Option';

  @override
  String get eGSpiceLevel => 'e.g. Spice level';

  @override
  String get customerMustChooseOne => 'Customer must choose one';

  @override
  String get eGMedium => 'e.g. Medium';

  @override
  String get addItem => 'Add item';

  @override
  String get productCreated => 'Product created';

  @override
  String newProduct(String value) {
    return 'New product · $value';
  }

  @override
  String get back => 'Back';

  @override
  String get couldNotLoadTags => 'Could not load tags and ingredients';

  @override
  String get basics => 'Basics';

  @override
  String images(String length) {
    return 'Images ($length)';
  }

  @override
  String get noImages => 'No images';

  @override
  String get main => 'Main';

  @override
  String options(String length) {
    return 'Options ($length)';
  }

  @override
  String get noOptions => 'No options';

  @override
  String get required => 'Required';

  @override
  String sizes(String length) {
    return 'Sizes ($length)';
  }

  @override
  String get noSizes => 'No sizes';

  @override
  String get addSize => 'Add size';

  @override
  String get additionalPrice => 'Additional price';

  @override
  String get addedToTheBase => 'Added to the base price. Use 0 for none.';

  @override
  String get addIngredient => 'Add ingredient';

  @override
  String get ingredient => 'Ingredient';

  @override
  String get qty => 'Qty';

  @override
  String get tagName => 'Tag name';

  @override
  String get managingOrder => 'Managing Order';

  @override
  String get noOrdersHere => 'No orders here';

  @override
  String get orderStatusUpdated => 'Order status updated';

  @override
  String errorUpdateStatus(String errorMessage) {
    return 'Error update status: $errorMessage';
  }

  @override
  String get changeAvatar => 'Change Avatar';

  @override
  String get imagePicker => 'Image Picker';

  @override
  String get uploadError => 'Upload Error';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get personalInfo => 'Personal info';

  @override
  String get thisIsHowOthers => 'This is how others will see you.';

  @override
  String get phone => 'Phone';

  @override
  String get gender => 'Gender';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get pleaseSelectAGender => 'Please select a gender';

  @override
  String get profileUpdated => 'Profile updated';

  @override
  String get couldNotSaveYour => 'Could not save your profile';

  @override
  String get chooseVoucher => 'Choose voucher';

  @override
  String get confirm => 'Confirm';

  @override
  String claimSuccess(String voucherName) {
    return 'Claim $voucherName success';
  }

  @override
  String get errorClaimVoucher => 'Error claim voucher';

  @override
  String get claimVoucher => 'Claim voucher';

  @override
  String get claim => 'Claim';

  @override
  String successCreateNewVoucher(String voucherName) {
    return 'Success create new voucher: $voucherName';
  }

  @override
  String get errorCreatingVoucher => 'Error creating voucher';

  @override
  String get createVoucher => 'Create voucher';

  @override
  String get voucherName => 'Voucher name';

  @override
  String get voucherCode => 'Voucher Code';

  @override
  String get maxClaim => 'Max claim';

  @override
  String get voucherDescription => 'Voucher description...';

  @override
  String get voucherType => 'Voucher Type';

  @override
  String get target => 'Target';

  @override
  String get myVouchers => 'My vouchers';

  @override
  String get detail => 'Detail';

  @override
  String get done => 'Done';

  @override
  String paginationRange(int first, int last, int totalItems) {
    return '$first-$last of $totalItems';
  }

  @override
  String get previous => 'Previous';

  @override
  String pageOf(String page, String totalPages) {
    return 'Page $page of $totalPages';
  }

  @override
  String get next => 'Next';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String addImage(String length, String maxItems) {
    return 'Add image ($length/$maxItems)';
  }

  @override
  String get tapAnImageTo => 'Tap an image to remove it.';

  @override
  String get tapToChooseImages => 'Tap to choose images';

  @override
  String get search => 'Search...';

  @override
  String get noDataAvailable => 'No data available';

  @override
  String get eGNoOnions => 'e.g. no onions, extra spicy';

  @override
  String get underKm => 'Under KM';

  @override
  String get discountAmount => 'Discount Amount';

  @override
  String get percentage => 'Percentage: ';

  @override
  String get theme_system => 'Theme system';

  @override
  String get theme_light => 'Light';

  @override
  String get theme_dark => 'Dark';

  @override
  String get new_arrival => 'New Arrival';

  @override
  String get best_sell => 'Best Seller';

  @override
  String get all_products => 'All Product';

  @override
  String get see_all => 'See all';

  @override
  String get no_address_yet => 'No address yet';

  @override
  String get add_address => 'Add Address';

  @override
  String get add_address_description =>
      'Enter the details of your new address.';

  @override
  String get address_name_label => 'Name';

  @override
  String get address_name_hint => 'Home, Office...';

  @override
  String get address_detail_label => 'Address';

  @override
  String get address_detail_hint => 'Street, ward, district, city';

  @override
  String get set_as_default_address => 'Set as default';

  @override
  String get default_label => 'Default';

  @override
  String get invalid_phone => 'Invalid Phone';

  @override
  String get close => 'Close';

  @override
  String get no_voucher_description =>
      'No description available for this voucher.';

  @override
  String get orders_ongoing => 'On going';

  @override
  String get orders_completed => 'Completed';

  @override
  String get orders_failed => 'Cancelled / failed';

  @override
  String get no_orders_in_group => 'No orders here yet';

  @override
  String get od_vouchers => 'Vouchers';

  @override
  String get od_address => 'Delivery address';

  @override
  String get od_phone => 'Phone';

  @override
  String get od_contact => 'Receiver';

  @override
  String get od_subtotal => 'Subtotal';

  @override
  String get od_order_discount => 'Order discount';

  @override
  String get od_delivery_fee => 'Delivery fee';

  @override
  String get od_delivery_discount => 'Delivery discount';

  @override
  String get od_total => 'Total';

  @override
  String get od_payment_method => 'Method';

  @override
  String get od_payment_status => 'Status';

  @override
  String get od_pay_pending => 'Pending';

  @override
  String get od_pay_completed => 'Paid';

  @override
  String get od_pay_cancelled => 'Cancelled';

  @override
  String get order_status_pending => 'Pending';

  @override
  String get order_status_preparing => 'Preparing';

  @override
  String get order_status_delivering => 'Delivering';

  @override
  String get order_status_completed => 'Completed';

  @override
  String get order_status_cancelled => 'Cancelled';

  @override
  String get order_status_rejected => 'Rejected';

  @override
  String get order_status_delivery_failed => 'Delivery failed';

  @override
  String get order_step_placed => 'Placed';

  @override
  String get order_step_delivered => 'Delivered';

  @override
  String get order_failure_cancelled => 'You cancelled this order.';

  @override
  String get order_failure_rejected =>
      'The restaurant could not accept this order.';

  @override
  String get order_failure_delivery_failed =>
      'We could not deliver this order.';

  @override
  String get orders_load_failed => 'Couldn\'t load your orders';

  @override
  String get order_detail_load_failed => 'Couldn\'t load this order';

  @override
  String get orders_empty_description => 'Orders you place will show up here.';

  @override
  String get orders_group_today => 'Today';

  @override
  String get orders_group_yesterday => 'Yesterday';

  @override
  String get orders_group_earlier => 'Earlier';

  @override
  String get od_summary => 'Summary';

  @override
  String get od_delivery_and_payment => 'Delivery & payment';

  @override
  String order_item_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get orders_empty_on_page =>
      'Nothing here on this page. Try another page.';
}
