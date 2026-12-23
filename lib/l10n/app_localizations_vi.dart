// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get login => 'Đăng nhập';

  @override
  String get register => 'Đăng ký';

  @override
  String get homepage => 'Trang chủ';

  @override
  String get what_you_want_today => 'Hôm nay bạn muốn dùng món gì?';

  @override
  String get load_product_fail => 'Không thể tải danh sách món ăn';

  @override
  String get no_product => 'Hiện chưa có món ăn nào';

  @override
  String get user_language => 'Ngôn ngữ';

  @override
  String get user_address => 'Địa chỉ';

  @override
  String get user_theme => 'Chủ đề';

  @override
  String get user_logout => 'Đăng xuất';

  @override
  String get user_profile => 'Thông tin của tôi';

  @override
  String get product_detail => 'Chi tiết sản phẩm';

  @override
  String get product_not_found => 'Không tìm thây sản phẩm';

  @override
  String get product_note_for_kitchen => 'Ghi chú cho nhà bếp';

  @override
  String get product_no_onion_placeholder => 'Không hành, cay,...';

  @override
  String product_please_choose(Object missing) {
    return 'Hãy chọn $missing';
  }

  @override
  String product_add_to_your_cart(Object productname, Object quantity) {
    return 'Đã thêm $quantity $productname vào giỏ hàng!';
  }

  @override
  String get product_pls_login_first => 'Hãy đăng nhập trước!';

  @override
  String product_add_to_cart(Object price) {
    return 'Thêm vào giỏ · $price';
  }

  @override
  String get product_size => 'Kích cỡ';

  @override
  String get product_select_size => 'Chọn kích cỡ';

  @override
  String get product_choose_one => 'Chọn một';

  @override
  String get product_none => 'Không';

  @override
  String get product_pls_choose_one => 'Hãy chọn một';

  @override
  String get product_review => 'Đánh giá';

  @override
  String get bot_home => 'Trang chủ';

  @override
  String get bot_vouchers => 'Phiếu giảm giá';

  @override
  String get bot_orders => 'Đơn hàng';

  @override
  String get bot_profile => 'Cá nhân';

  @override
  String get edited => 'chỉnh sửa';

  @override
  String get retry => 'Thử lại';

  @override
  String get no_review => 'Không có đánh giá';

  @override
  String get order_complaint => 'Khiếu nại';

  @override
  String get order_review => 'Đánh giá';

  @override
  String get review_comment_hint => 'Để lại một đánh giá';

  @override
  String get review_rate_at_least_one => 'Hãy đánh giá ít nhất một item';

  @override
  String get submit => 'Gửi';

  @override
  String get admin_page => 'Quản lí';

  @override
  String get admin_menu => 'Menu Quản lí';

  @override
  String get manage_products => 'Quản lí sản phẩm';

  @override
  String get manage_tags => 'Quản lí Nhãn';

  @override
  String get manage_branchs => 'Quản lí Chi nhánh';

  @override
  String get manage_ingredients => 'Quản lí Nguyên liệu';

  @override
  String get manage_staffs => 'Quản lí Nhân viên';

  @override
  String get manage_vouchers => 'Quản lí Phiếu giảm giá';

  @override
  String get manage_campaigns => 'Quản lí Chiến dịch';

  @override
  String get create_new_product => 'Tạo sản phẩm mới';

  @override
  String get image => 'Hình ảnh';

  @override
  String get name => 'Tên';

  @override
  String get status => 'Trạng thái';

  @override
  String get price => 'Giá';

  @override
  String get action => 'Hành động';

  @override
  String get edit => 'Chỉnh sửa';

  @override
  String get unit => 'Đơn vị tính';

  @override
  String get branch => 'Chi nhánh';

  @override
  String error_update_staff_info(Object error) {
    return 'Lỗi cập nhật thông tin nhân viên: $error';
  }

  @override
  String get success_update_staff_info =>
      'Cập nhật thông tin nhân viên thành công';

  @override
  String get create_staff => 'Tạo nhân viên';

  @override
  String get email => 'Email';

  @override
  String get password => 'Mật khẩu';

  @override
  String get displayname => 'Tên hiển thị';

  @override
  String get select_branch => 'Chọn chi nhánh';

  @override
  String get save => 'Lưu';

  @override
  String get field_required => 'Trường này là bắt buộc';

  @override
  String get invalid_email => 'Email không hợp lệ';

  @override
  String get password_lenght_invalid => 'Mật khẩu phải từ 8 đến 72 ký tự';

  @override
  String get create_staff_failed => 'Tạo nhân viên thất bại';

  @override
  String get create_staff_success => 'Tạo nhân viên thành công';

  @override
  String error_create_staff(Object message) {
    return 'Tạo nhân viên thất bại: $message';
  }

  @override
  String get staff_menu => 'Menu Nhân viên';

  @override
  String get branch_stock => 'Kho chi nhánh';

  @override
  String get quantity => 'Số lượng';

  @override
  String get staff_branch_load_failed =>
      'Không thể tải thông tin chi nhánh của bạn';

  @override
  String get import_ingredient => 'Nhập kho';

  @override
  String get import_quantity => 'Số lượng nhập thêm';

  @override
  String get current_quantity => 'Số lượng hiện tại';

  @override
  String get invalid_quantity => 'Nhập số lượng lớn hơn 0';

  @override
  String get import_ingredient_success => 'Đã cập nhật kho';

  @override
  String error_import_ingredient(String message) {
    return 'Cập nhật kho thất bại: $message';
  }

  @override
  String get cancel => 'Hủy';

  @override
  String get noAddressesFound => 'Không tìm thấy địa chỉ.';

  @override
  String get donTHaveAn => 'Chưa có tài khoản?';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get loginWithGoogle => 'Đăng nhập bằng Google';

  @override
  String get alreadyHaveAnAccount => 'Đã có tài khoản?';

  @override
  String get confirmPassword => 'Xác nhận mật khẩu';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String get passwordAndConfirmedPassword =>
      'Mật khẩu và mật khẩu xác nhận không khớp';

  @override
  String get address => 'Địa chỉ';

  @override
  String get longitude => 'Kinh độ';

  @override
  String get latitude => 'Vĩ độ';

  @override
  String get changeProductAvailability => 'Thay đổi sản phẩm được bán';

  @override
  String get leaveOffToKeep => 'Tắt để giữ nguyên các sản phẩm hiện tại';

  @override
  String get productAvailability => 'Sản phẩm được bán';

  @override
  String get allProducts => 'Tất cả sản phẩm';

  @override
  String get allProductsExcept => 'Tất cả sản phẩm trừ...';

  @override
  String get chooseTheProductsThis =>
      'Chọn các sản phẩm chi nhánh này không bán';

  @override
  String get excludedProducts => 'Sản phẩm loại trừ';

  @override
  String get yourCart => 'Giỏ hàng của bạn';

  @override
  String get yourCartIsEmpty => 'Giỏ hàng của bạn đang trống';

  @override
  String get cartAddNote => 'Thêm ghi chú';

  @override
  String get cartBrowseMenu => 'Xem thực đơn';

  @override
  String get cartSubtotalHint => 'Chưa gồm phí giao hàng và giảm giá';

  @override
  String get proceedToCheckout => 'Tiến hành thanh toán';

  @override
  String get active => 'HOẠT ĐỘNG';

  @override
  String get inactive => 'KHÔNG HOẠT ĐỘNG';

  @override
  String get ingredientName => 'Tên nguyên liệu';

  @override
  String get ingredientDescription => 'Mô tả nguyên liệu';

  @override
  String get ingredientUnit => 'Đơn vị nguyên liệu';

  @override
  String get description => 'Mô tả';

  @override
  String get active2 => 'Hoạt động';

  @override
  String get ingredients => 'Nguyên liệu';

  @override
  String get orderSuccessfullyCancelled => 'Đã hủy đơn hàng thành công';

  @override
  String get couldNotCancelOrder => 'Không thể hủy đơn hàng';

  @override
  String order(String orderId) {
    return 'Đơn hàng $orderId';
  }

  @override
  String get info => 'Thông tin';

  @override
  String deliveryTo(String address) {
    return 'Giao đến: $address';
  }

  @override
  String contactPhone(String contactPhone) {
    return 'Số điện thoại liên hệ: $contactPhone';
  }

  @override
  String forText(String contactName) {
    return 'Người nhận: $contactName';
  }

  @override
  String get items => 'Các món';

  @override
  String get pricing => 'Chi tiết giá:';

  @override
  String total(String priceBeforeDiscount) {
    return 'Tổng tiền: $priceBeforeDiscount';
  }

  @override
  String orderDiscount(String orderDiscount) {
    return 'Giảm giá đơn hàng: $orderDiscount';
  }

  @override
  String deliveryFee(String deliveryFee) {
    return 'Phí giao hàng: $deliveryFee';
  }

  @override
  String deliveryDiscount(String deliveryDiscount) {
    return 'Giảm phí giao hàng: $deliveryDiscount';
  }

  @override
  String finalPrice(String finalPrice) {
    return 'Thành tiền: $finalPrice';
  }

  @override
  String get payment => 'Thanh toán';

  @override
  String paymentMethod(String name) {
    return 'Phương thức thanh toán: $name';
  }

  @override
  String status2(String name) {
    return 'Trạng thái: $name';
  }

  @override
  String get cancelOrder => 'Hủy đơn hàng';

  @override
  String get areYouSureYou => 'Bạn có chắc muốn hủy đơn hàng này không?';

  @override
  String get thisActionCanNot =>
      'Hành động này không thể hoàn tác. Đơn hàng của bạn sẽ bị hủy.';

  @override
  String get keepOrder => 'Giữ đơn hàng';

  @override
  String get cancelOrder2 => 'Hủy đơn hàng';

  @override
  String get orderHistory => 'Lịch sử đơn hàng';

  @override
  String createOrderSuccessOrder(String orderId) {
    return 'Tạo đơn hàng thành công, mã đơn: $orderId';
  }

  @override
  String get preview => 'Xem trước';

  @override
  String get chooseVouchers => 'Chọn voucher';

  @override
  String get placeOrder => 'Đặt hàng';

  @override
  String get paymentMethod2 => 'Phương thức thanh toán:';

  @override
  String get errorLoadingPreviewOrder => 'Lỗi khi tải bản xem trước đơn hàng';

  @override
  String get unitPrice => 'Đơn giá';

  @override
  String get tags => 'Nhãn';

  @override
  String get addOption => 'Thêm tùy chọn';

  @override
  String get option => 'Tùy chọn';

  @override
  String get eGSpiceLevel => 'VD: Mức độ cay';

  @override
  String get customerMustChooseOne => 'Khách hàng phải chọn một';

  @override
  String get eGMedium => 'VD: Vừa';

  @override
  String get addItem => 'Thêm mục';

  @override
  String get productCreated => 'Đã tạo sản phẩm';

  @override
  String newProduct(String value) {
    return 'Sản phẩm mới · $value';
  }

  @override
  String get back => 'Quay lại';

  @override
  String get couldNotLoadTags => 'Không thể tải nhãn và nguyên liệu';

  @override
  String get basics => 'Thông tin cơ bản';

  @override
  String images(String length) {
    return 'Hình ảnh ($length)';
  }

  @override
  String get noImages => 'Không có hình ảnh';

  @override
  String get main => 'Chính';

  @override
  String options(String length) {
    return 'Tùy chọn ($length)';
  }

  @override
  String get noOptions => 'Không có tùy chọn';

  @override
  String get required => 'Bắt buộc';

  @override
  String sizes(String length) {
    return 'Kích cỡ ($length)';
  }

  @override
  String get noSizes => 'Không có kích cỡ';

  @override
  String get addSize => 'Thêm kích cỡ';

  @override
  String get additionalPrice => 'Giá cộng thêm';

  @override
  String get addedToTheBase => 'Được cộng vào giá gốc. Nhập 0 nếu không có.';

  @override
  String get addIngredient => 'Thêm nguyên liệu';

  @override
  String get ingredient => 'Nguyên liệu';

  @override
  String get qty => 'SL';

  @override
  String get tagName => 'Tên nhãn';

  @override
  String get managingOrder => 'Quản lý đơn hàng';

  @override
  String get noOrdersHere => 'Chưa có đơn hàng nào';

  @override
  String get orderStatusUpdated => 'Đã cập nhật trạng thái đơn hàng';

  @override
  String errorUpdateStatus(String errorMessage) {
    return 'Lỗi cập nhật trạng thái: $errorMessage';
  }

  @override
  String get changeAvatar => 'Đổi ảnh đại diện';

  @override
  String get imagePicker => 'Chọn ảnh';

  @override
  String get uploadError => 'Lỗi tải lên';

  @override
  String get editProfile => 'Chỉnh sửa hồ sơ';

  @override
  String get personalInfo => 'Thông tin cá nhân';

  @override
  String get thisIsHowOthers => 'Đây là cách người khác nhìn thấy bạn.';

  @override
  String get phone => 'Số điện thoại';

  @override
  String get gender => 'Giới tính';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get pleaseSelectAGender => 'Vui lòng chọn giới tính';

  @override
  String get profileUpdated => 'Đã cập nhật hồ sơ';

  @override
  String get couldNotSaveYour => 'Không thể lưu hồ sơ của bạn';

  @override
  String get chooseVoucher => 'Chọn voucher';

  @override
  String get confirm => 'Xác nhận';

  @override
  String claimSuccess(String voucherName) {
    return 'Nhận $voucherName thành công';
  }

  @override
  String get errorClaimVoucher => 'Lỗi khi nhận voucher';

  @override
  String get claimVoucher => 'Nhận voucher';

  @override
  String get claim => 'Nhận';

  @override
  String successCreateNewVoucher(String voucherName) {
    return 'Tạo voucher mới thành công: $voucherName';
  }

  @override
  String get errorCreatingVoucher => 'Lỗi khi tạo voucher';

  @override
  String get createVoucher => 'Tạo voucher';

  @override
  String get voucherName => 'Tên voucher';

  @override
  String get voucherCode => 'Mã voucher';

  @override
  String get maxClaim => 'Số lượt nhận tối đa';

  @override
  String get voucherDescription => 'Mô tả voucher...';

  @override
  String get voucherType => 'Loại voucher';

  @override
  String get target => 'Đối tượng áp dụng';

  @override
  String get myVouchers => 'Voucher của tôi';

  @override
  String get detail => 'Chi tiết';

  @override
  String get done => 'Xong';

  @override
  String paginationRange(int first, int last, int totalItems) {
    return '$first-$last trên $totalItems';
  }

  @override
  String get previous => 'Trước';

  @override
  String pageOf(String page, String totalPages) {
    return 'Trang $page / $totalPages';
  }

  @override
  String get next => 'Sau';

  @override
  String get somethingWentWrong => 'Đã xảy ra lỗi';

  @override
  String addImage(String length, String maxItems) {
    return 'Thêm ảnh ($length/$maxItems)';
  }

  @override
  String get tapAnImageTo => 'Nhấn vào ảnh để xóa.';

  @override
  String get tapToChooseImages => 'Nhấn để chọn ảnh';

  @override
  String get search => 'Tìm kiếm...';

  @override
  String get noDataAvailable => 'Không có dữ liệu';

  @override
  String get eGNoOnions => 'VD: không hành, thêm cay';

  @override
  String get underKm => 'Dưới (km)';

  @override
  String get discountAmount => 'Số tiền giảm';

  @override
  String get percentage => 'Phần trăm: ';

  @override
  String get theme_system => 'Theo hệ thống';

  @override
  String get theme_light => 'Sáng';

  @override
  String get theme_dark => 'Tối';

  @override
  String get new_arrival => 'Sản phẩm mới';

  @override
  String get best_sell => 'Bán chạy nhất';

  @override
  String get all_products => 'Tất cả sản phẩm';

  @override
  String get see_all => 'Xem tất cả';

  @override
  String get no_address_yet => 'Chưa có địa chỉ';

  @override
  String get add_address => 'Thêm địa chỉ';

  @override
  String get add_address_description => 'Nhập thông tin địa chỉ mới.';

  @override
  String get address_name_label => 'Tên';

  @override
  String get address_name_hint => 'Nhà, Công ty...';

  @override
  String get address_detail_label => 'Địa chỉ';

  @override
  String get address_detail_hint => 'Số nhà, đường, phường, quận, thành phố';

  @override
  String get set_as_default_address => 'Đặt làm mặc định';

  @override
  String get default_label => 'Mặc định';

  @override
  String get invalid_phone => 'SĐT không hợp lệ';

  @override
  String get close => 'Đóng';

  @override
  String get no_voucher_description => 'Voucher này chưa có mô tả.';

  @override
  String get orders_ongoing => 'Đang xử lý';

  @override
  String get orders_completed => 'Hoàn thành';

  @override
  String get orders_failed => 'Đã hủy / thất bại';

  @override
  String get no_orders_in_group => 'Chưa có đơn hàng nào';

  @override
  String get od_vouchers => 'Voucher';

  @override
  String get od_address => 'Địa chỉ giao hàng';

  @override
  String get od_phone => 'Số điện thoại';

  @override
  String get od_contact => 'Người nhận';

  @override
  String get od_subtotal => 'Tạm tính';

  @override
  String get od_order_discount => 'Giảm giá đơn hàng';

  @override
  String get od_delivery_fee => 'Phí giao hàng';

  @override
  String get od_delivery_discount => 'Giảm phí giao hàng';

  @override
  String get od_total => 'Tổng cộng';

  @override
  String get od_payment_method => 'Phương thức';

  @override
  String get od_payment_status => 'Trạng thái';

  @override
  String get od_pay_pending => 'Chờ thanh toán';

  @override
  String get od_pay_completed => 'Đã thanh toán';

  @override
  String get od_pay_cancelled => 'Đã hủy';

  @override
  String get order_status_pending => 'Chờ xác nhận';

  @override
  String get order_status_preparing => 'Đang chuẩn bị';

  @override
  String get order_status_delivering => 'Đang giao';

  @override
  String get order_status_completed => 'Hoàn thành';

  @override
  String get order_status_cancelled => 'Đã hủy';

  @override
  String get order_status_rejected => 'Bị từ chối';

  @override
  String get order_status_delivery_failed => 'Giao thất bại';

  @override
  String get order_step_placed => 'Đã đặt';

  @override
  String get order_step_delivered => 'Đã nhận';

  @override
  String get order_failure_cancelled => 'Bạn đã hủy đơn hàng này.';

  @override
  String get order_failure_rejected => 'Nhà hàng không thể nhận đơn hàng này.';

  @override
  String get order_failure_delivery_failed =>
      'Chúng tôi không thể giao đơn hàng này.';

  @override
  String get orders_load_failed => 'Không thể tải đơn hàng';

  @override
  String get order_detail_load_failed => 'Không thể tải đơn hàng này';

  @override
  String get orders_empty_description =>
      'Các đơn hàng bạn đặt sẽ hiển thị tại đây.';

  @override
  String get orders_group_today => 'Hôm nay';

  @override
  String get orders_group_yesterday => 'Hôm qua';

  @override
  String get orders_group_earlier => 'Trước đó';

  @override
  String get od_summary => 'Tổng kết';

  @override
  String get od_delivery_and_payment => 'Giao hàng & thanh toán';

  @override
  String order_item_count(int count) {
    return '$count món';
  }

  @override
  String get orders_empty_on_page =>
      'Trang này không có đơn hàng nào. Hãy thử trang khác.';

  @override
  String get home_welcome => 'Chào mừng';

  @override
  String home_welcome_user(String name) {
    return 'Chào mừng, $name';
  }

  @override
  String get home_tag_all => 'Tất cả';

  @override
  String get home_more_tags => 'Xem thêm thẻ';

  @override
  String get home_more_tags_failed => 'Không thể tải thêm thẻ';

  @override
  String get home_more_products_failed => 'Không thể tải thêm món';

  @override
  String get user_account => 'Tài khoản';

  @override
  String get user_preferences => 'Tùy chọn';

  @override
  String get role_customer => 'Khách hàng';

  @override
  String get role_staff => 'Nhân viên';

  @override
  String get role_admin => 'Quản trị viên';

  @override
  String get email_verified => 'Email đã xác minh';

  @override
  String get email_not_verified => 'Email chưa xác minh';

  @override
  String get logout_confirm_title => 'Đăng xuất?';

  @override
  String get logout_confirm_description =>
      'Bạn sẽ cần đăng nhập lại để sử dụng tài khoản.';

  @override
  String get user_security => 'Bảo mật';

  @override
  String get verify_email_title => 'Xác minh email';

  @override
  String get verify_email_intro =>
      'Chúng tôi sẽ gửi mã đến email bạn dùng để đăng nhập.';

  @override
  String get verify_email_send => 'Gửi mã';

  @override
  String get verify_email_enter_code => 'Nhập mã 8 ký tự trong email.';

  @override
  String get verify_email_verify => 'Xác minh';

  @override
  String get verify_email_resend => 'Gửi lại mã';

  @override
  String verify_email_resend_in(int seconds) {
    return 'Gửi lại mã (${seconds}s)';
  }

  @override
  String get verify_email_sent => 'Đã gửi mã. Hãy kiểm tra email.';

  @override
  String get verify_email_send_failed => 'Không thể gửi mã';

  @override
  String get verify_email_incomplete => 'Hãy nhập đủ mã';

  @override
  String get verify_email_success => 'Đã xác minh email';

  @override
  String get verify_email_failed => 'Không thể xác minh email';

  @override
  String get change_password => 'Đổi mật khẩu';

  @override
  String get current_password => 'Mật khẩu hiện tại';

  @override
  String get new_password => 'Mật khẩu mới';

  @override
  String get confirm_new_password => 'Xác nhận mật khẩu mới';

  @override
  String get password_same_as_current =>
      'Mật khẩu mới phải khác mật khẩu hiện tại';

  @override
  String get password_changed => 'Đã đổi mật khẩu';

  @override
  String get password_change_failed => 'Không thể đổi mật khẩu';

  @override
  String get auth_welcome_back => 'Chào mừng trở lại';

  @override
  String get auth_sign_in_subtitle => 'Đăng nhập để tiếp tục';

  @override
  String get auth_create_account => 'Tạo tài khoản';

  @override
  String get auth_email_hint => 'Nhập email của bạn';

  @override
  String get auth_password_hint => 'Nhập mật khẩu';

  @override
  String get auth_confirm_password_hint => 'Nhập lại mật khẩu';

  @override
  String get auth_display_name_hint => 'Nhập tên hiển thị';

  @override
  String get forgot_password_title => 'Quên mật khẩu';

  @override
  String get forgot_password_intro =>
      'Nhập email của bạn, chúng tôi sẽ gửi mã.';

  @override
  String forgot_password_enter_code(String email) {
    return 'Nhập mã 8 ký tự đã gửi đến $email';
  }

  @override
  String get forgot_password_reset => 'Đặt lại mật khẩu';

  @override
  String get forgot_password_change_email => 'Đổi email';

  @override
  String get forgot_password_success => 'Đã đổi mật khẩu. Vui lòng đăng nhập.';

  @override
  String get forgot_password_failed => 'Không thể đặt lại mật khẩu';

  @override
  String product_contains(String ingredients) {
    return 'Thành phần: $ingredients';
  }

  @override
  String product_more_ingredients(int count) {
    return '+$count món khác';
  }

  @override
  String product_quantity_range(int max) {
    return 'Số lượng phải từ 1 đến $max';
  }

  @override
  String get review_load_failed => 'Không thể tải đánh giá';

  @override
  String review_stars(int rating) {
    return '$rating trên 5 sao';
  }

  @override
  String get preview_total => 'Tổng cộng';

  @override
  String get preview_estimate => 'Tạm tính';

  @override
  String get preview_select_branch => 'Chọn chi nhánh';

  @override
  String get preview_branch_required => 'Vui lòng chọn chi nhánh';

  @override
  String get preview_phone_required => 'Vui lòng nhập số điện thoại';

  @override
  String get preview_item_unavailable => 'Không thể đặt';

  @override
  String get preview_remove => 'Xóa';

  @override
  String get preview_no_order_voucher => 'Chưa có voucher đơn hàng';

  @override
  String get preview_no_delivery_voucher => 'Chưa có voucher giao hàng';

  @override
  String get preview_fix_items => 'Xóa các món được đánh dấu để tiếp tục';

  @override
  String get preview_error_address_required =>
      'Vui lòng chọn địa chỉ giao hàng';

  @override
  String get preview_error_out_of_range =>
      'Địa chỉ nằm ngoài phạm vi giao hàng';

  @override
  String get preview_error_branch_not_found =>
      'Chi nhánh này không còn khả dụng';

  @override
  String get preview_error_branch_closed => 'Chi nhánh đang đóng cửa';

  @override
  String get preview_error_product_unavailable => 'Sản phẩm không còn bán';

  @override
  String get preview_error_invalid_size => 'Kích cỡ này không còn bán';

  @override
  String get preview_error_invalid_option => 'Có tùy chọn không còn bán';

  @override
  String get preview_error_empty_cart => 'Đơn hàng không có món nào';

  @override
  String get preview_error_invalid_quantity => 'Số lượng không hợp lệ';

  @override
  String get preview_error_size_required => 'Cần chọn kích cỡ';

  @override
  String get preview_error_option_required => 'Thiếu tùy chọn bắt buộc';

  @override
  String get preview_error_delivery_fee => 'Không tính được phí giao hàng';

  @override
  String get preview_error_user_not_found => 'Không tìm thấy tài khoản của bạn';

  @override
  String get preview_error_unknown => 'Có lỗi cần kiểm tra';

  @override
  String get preview_voucher_expired => 'Voucher đã hết hạn';

  @override
  String get preview_voucher_used => 'Voucher đã được sử dụng';

  @override
  String get preview_voucher_not_owned =>
      'Voucher không thuộc tài khoản của bạn';

  @override
  String get preview_voucher_conflict =>
      'Không dùng chung được với voucher còn lại';

  @override
  String get preview_voucher_inactive => 'Voucher đang bị tạm ngưng';

  @override
  String get preview_voucher_not_started =>
      'Voucher chưa đến thời gian sử dụng';

  @override
  String get preview_voucher_wrong_target =>
      'Đơn hàng chưa đủ điều kiện áp dụng voucher';

  @override
  String get preview_voucher_rejected =>
      'Đơn hàng chưa đủ điều kiện áp dụng voucher';

  @override
  String get preview_delivery_section => 'Giao hàng';

  @override
  String get preview_delivery_fee => 'Phí giao hàng';

  @override
  String get preview_delivery_fee_pending =>
      'Chọn chi nhánh và địa chỉ để xem phí';

  @override
  String get preview_branches_failed => 'Không tải được danh sách chi nhánh';

  @override
  String get address_label => 'Địa chỉ giao hàng';

  @override
  String get address_search_hint => 'Tìm địa chỉ';

  @override
  String get address_pick_suggestion => 'Chọn một địa chỉ trong danh sách';

  @override
  String get address_clear => 'Xóa';

  @override
  String get address_search_failed => 'Không tìm được địa chỉ';

  @override
  String preview_distance(String km) {
    return 'Khoảng cách: $km km';
  }

  @override
  String get preview_order_failed =>
      'Không thể đặt hàng. Hãy kiểm tra lịch sử đơn hàng trước khi thử lại.';

  @override
  String preview_you_save(String amount) {
    return 'Bạn tiết kiệm $amount';
  }

  @override
  String get preview_voucher_failed =>
      'Không thể áp dụng voucher lúc này. Vui lòng thử lại sau.';

  @override
  String get voucher_status_unused => 'Chưa dùng';

  @override
  String get voucher_status_used => 'Đã dùng';

  @override
  String get voucher_status_expired => 'Hết hạn';

  @override
  String voucher_valid_until(String date) {
    return 'Có hiệu lực đến $date';
  }

  @override
  String voucher_starts(String date) {
    return 'Bắt đầu từ $date';
  }

  @override
  String get voucher_copy_code => 'Sao chép mã';

  @override
  String get voucher_code_copied => 'Đã sao chép mã';

  @override
  String get voucher_code_required => 'Vui lòng nhập mã voucher';

  @override
  String get voucher_load_failed => 'Không tải được voucher của bạn';

  @override
  String get voucher_empty_unused => 'Không có voucher chưa dùng';

  @override
  String get voucher_empty_used => 'Không có voucher đã dùng';

  @override
  String get gender_male => 'Nam';

  @override
  String get gender_female => 'Nữ';

  @override
  String get gender_other => 'Khác';

  @override
  String get language_system => 'Mặc định hệ thống';

  @override
  String get delete_address => 'Xóa địa chỉ';
}
