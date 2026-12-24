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
  String get review_submitted => 'Đã gửi đánh giá';

  @override
  String get review_submit_failed => 'Không thể gửi đánh giá';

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
  String get quantity_not_a_number => 'Số lượng phải là số';

  @override
  String get import_ingredient_success => 'Đã cập nhật kho';

  @override
  String get stock_status_in_stock => 'Còn hàng';

  @override
  String get stock_status_out_of_stock => 'Hết hàng';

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
  String get addItem => 'Thêm lựa chọn';

  @override
  String get productCreated => 'Đã tạo sản phẩm';

  @override
  String newProduct(String value) {
    return 'Sản phẩm mới · $value';
  }

  @override
  String get back => 'Quay lại';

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
  String get od_pay_failed => 'Thanh toán thất bại';

  @override
  String get od_refund => 'Hoàn tiền';

  @override
  String get od_refund_pending => 'Đang chờ';

  @override
  String get od_refund_note => 'Nhà hàng sẽ hoàn lại tiền cho bạn.';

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
  String get home_more_tags => 'Xem thêm nhãn';

  @override
  String get home_more_tags_failed => 'Không thể tải thêm nhãn';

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

  @override
  String get staff_tab_new => 'Mới';

  @override
  String get staff_tab_in_progress => 'Đang xử lý';

  @override
  String get staff_tab_done => 'Hoàn thành';

  @override
  String get staff_tab_closed => 'Đã đóng';

  @override
  String staff_refresh_in(int seconds) {
    return 'Làm mới sau $seconds giây';
  }

  @override
  String get staff_refreshing => 'Đang làm mới...';

  @override
  String get staff_default_name => 'Nhân viên';

  @override
  String get staff_action_reject => 'Từ chối';

  @override
  String get staff_action_prepare => 'Chuẩn bị';

  @override
  String get staff_action_deliver => 'Giao hàng';

  @override
  String get staff_action_delivery_failed => 'Giao thất bại';

  @override
  String get staff_action_delivery_success => 'Giao thành công';

  @override
  String get staff_confirm_reject_title => 'Từ chối đơn này?';

  @override
  String get staff_confirm_delivery_failed_title => 'Đánh dấu giao thất bại?';

  @override
  String get staff_confirm_delivery_success_title => 'Xác nhận đã giao đơn?';

  @override
  String get staff_confirm_description => 'Không thể hoàn tác thao tác này.';

  @override
  String get staff_status_update_failed => 'Không thể cập nhật trạng thái đơn';

  @override
  String get staff_shortage_warning =>
      'Chưa thể chuẩn bị: một số món thiếu nguyên liệu.';

  @override
  String staff_missing_ingredients(String ingredients) {
    return 'Thiếu: $ingredients';
  }

  @override
  String get staff_not_enough_ingredients => 'Không đủ nguyên liệu';

  @override
  String staff_item_note(String note) {
    return 'Ghi chú: $note';
  }

  @override
  String get staff_no_order_voucher => 'Không dùng voucher đơn hàng';

  @override
  String get staff_no_delivery_voucher => 'Không dùng voucher giao hàng';

  @override
  String get staff_failure_cancelled => 'Khách hàng đã hủy đơn này.';

  @override
  String get staff_failure_rejected => 'Đơn này đã bị từ chối.';

  @override
  String get staff_failure_delivery_failed => 'Đơn này giao không thành công.';

  @override
  String get staff_total_discount => 'Tổng giảm giá';

  @override
  String get staff_refund => 'Hoàn tiền';

  @override
  String get staff_refund_required => 'Cần hoàn tiền';

  @override
  String get staff_refund_not_required => 'Không cần hoàn tiền';

  @override
  String get staff_pay_cod => 'Thanh toán khi nhận hàng';

  @override
  String get staff_payment_updated => 'Cập nhật';

  @override
  String get staff_copy => 'Sao chép';

  @override
  String get staff_copied => 'Đã sao chép';

  @override
  String get stats_pick_range => 'Chọn khoảng ngày';

  @override
  String get stats_revenue => 'Doanh thu';

  @override
  String get stats_completed_orders => 'Đơn hoàn thành';

  @override
  String get stats_cancelled_orders => 'Đơn đã hủy';

  @override
  String stats_cancel_rate(int percent) {
    return '$percent% số đơn đã kết thúc';
  }

  @override
  String get stats_items_sold => 'Sản phẩm đã bán';

  @override
  String get stats_average_order => 'Giá trị đơn trung bình';

  @override
  String get stats_top_products => 'Sản phẩm bán chạy';

  @override
  String get stats_best_branch => 'Chi nhánh tốt nhất';

  @override
  String get stats_no_orders =>
      'Không có đơn hoàn thành hoặc đã hủy trong khoảng này';

  @override
  String get stats_load_failed => 'Không thể tải thống kê';

  @override
  String get filter_search => 'Tìm kiếm';

  @override
  String get filter_search_name => 'Tìm theo tên';

  @override
  String get filter_all_tags => 'Tất cả nhãn';

  @override
  String get filter_all_branches => 'Tất cả chi nhánh';

  @override
  String get branch_load_more_failed => 'Không thể tải thêm chi nhánh';

  @override
  String get filter_load_more => 'Tải thêm';

  @override
  String get inactive2 => 'Ngừng hoạt động';

  @override
  String get create_step_images => 'Hình ảnh';

  @override
  String get create_step_options => 'Tùy chọn';

  @override
  String get create_step_sizes => 'Kích cỡ';

  @override
  String get create_step_review => 'Xem lại';

  @override
  String get create_submit => 'Tạo sản phẩm';

  @override
  String get create_failed => 'Không thể tạo sản phẩm';

  @override
  String get create_name_required => 'Vui lòng nhập tên';

  @override
  String get create_price_invalid => 'Nhập giá hợp lệ';

  @override
  String get create_price_digits_only => 'Chỉ nhập chữ số, không dùng . hoặc ,';

  @override
  String get create_additional_invalid => 'Nhập 0 hoặc số dương';

  @override
  String get create_option_name_required => 'Vui lòng nhập tên tùy chọn';

  @override
  String get create_item_name_required => 'Vui lòng nhập tên lựa chọn';

  @override
  String get create_size_name_required => 'Vui lòng nhập tên kích cỡ';

  @override
  String get create_pick_ingredient => 'Chọn một nguyên liệu';

  @override
  String get create_quantity_invalid => 'Phải lớn hơn 0';

  @override
  String get create_no_options_hint =>
      'Chưa có tùy chọn. Không bắt buộc, ví dụ \"Độ cay\" hoặc \"Thêm sốt\".';

  @override
  String get create_no_sizes_hint =>
      'Chưa có kích cỡ. Thêm các cỡ như Nhỏ, Vừa, Lớn kèm giá thêm và nguyên liệu của từng cỡ.';

  @override
  String get create_no_tags => 'Chưa có nhãn nào';

  @override
  String get create_no_ingredients => 'Chưa có nguyên liệu nào để chọn.';

  @override
  String get create_thumbnail => 'Ảnh đại diện';

  @override
  String get create_discard_title => 'Bỏ sản phẩm này?';

  @override
  String get create_discard_body => 'Thông tin đã nhập sẽ bị mất.';

  @override
  String get create_keep_editing => 'Tiếp tục sửa';

  @override
  String get create_discard => 'Bỏ';

  @override
  String get create_remove_option_title => 'Xóa tùy chọn này?';

  @override
  String get create_remove_option_body =>
      'Tùy chọn và các lựa chọn bên trong sẽ bị xóa.';

  @override
  String get create_remove_size_title => 'Xóa kích cỡ này?';

  @override
  String get create_remove_size_body =>
      'Kích cỡ và nguyên liệu của nó sẽ bị xóa.';

  @override
  String get create_remove => 'Xóa';

  @override
  String get create_next => 'Tiếp';

  @override
  String get create_pick_tags => 'Chọn nhãn';

  @override
  String get create_option_items => 'Các lựa chọn';

  @override
  String image_limit_skipped(int max, int skipped) {
    return 'Tối đa $max ảnh. Đã bỏ qua $skipped ảnh.';
  }

  @override
  String get create_more_ingredients_failed => 'Không thể tải thêm nguyên liệu';

  @override
  String get productUpdated => 'Đã cập nhật sản phẩm';

  @override
  String get tag_create_title => 'Tạo nhãn';

  @override
  String get tag_update_title => 'Cập nhật nhãn';

  @override
  String get tag_name_hint => 'Nhập tên nhãn...';

  @override
  String get tag_name_required => 'Tên nhãn không được để trống';

  @override
  String get tag_create_submit => 'Tạo';

  @override
  String get tag_update_submit => 'Cập nhật';

  @override
  String get tag_created => 'Đã tạo nhãn';

  @override
  String get tag_updated => 'Đã cập nhật nhãn';

  @override
  String get tag_create_failed => 'Không thể tạo nhãn';

  @override
  String get tag_update_failed => 'Không thể cập nhật nhãn';

  @override
  String get edit_failed => 'Không thể lưu thay đổi';

  @override
  String get edit_discard_title => 'Bỏ các thay đổi?';

  @override
  String get edit_discard_body => 'Các thay đổi của bạn chưa được lưu.';

  @override
  String editProductSection(String value) {
    return 'Sửa · $value';
  }

  @override
  String get branch_create_title => 'Thêm chi nhánh';

  @override
  String get branch_update_title => 'Sửa chi nhánh';

  @override
  String get branch_created => 'Đã tạo chi nhánh';

  @override
  String get branch_updated => 'Đã cập nhật chi nhánh';

  @override
  String get branch_save_failed => 'Không lưu được chi nhánh';

  @override
  String get branch_address_too_long => 'Địa chỉ dài quá 255 ký tự';

  @override
  String get ingredient_create_title => 'Thêm nguyên liệu';

  @override
  String get ingredient_update_title => 'Sửa nguyên liệu';

  @override
  String get ingredient_create_submit => 'Tạo';

  @override
  String get ingredient_update_submit => 'Lưu';

  @override
  String get ingredient_created => 'Đã tạo nguyên liệu';

  @override
  String get ingredient_updated => 'Đã cập nhật nguyên liệu';

  @override
  String get ingredient_create_failed => 'Không tạo được nguyên liệu';

  @override
  String get ingredient_update_failed => 'Không cập nhật được nguyên liệu';

  @override
  String get ingredient_name_required => 'Tên nguyên liệu không được để trống';

  @override
  String get ingredient_name_too_long => 'Tên dài quá 255 ký tự';

  @override
  String get ingredient_description_too_long => 'Mô tả dài quá 255 ký tự';

  @override
  String get ingredient_unit_required => 'Đơn vị không được để trống';

  @override
  String get ingredient_unit_too_long => 'Đơn vị dài quá 50 ký tự';

  @override
  String get voucher_status_scheduled => 'Sắp diễn ra';

  @override
  String get voucher_type_fixed_off_order => 'Giảm số tiền cố định cho đơn';

  @override
  String get voucher_type_percentage_off_order => 'Giảm phần trăm cho đơn';

  @override
  String get voucher_type_delivery_flat_under_km =>
      'Giảm phí giao hàng theo khoảng cách';

  @override
  String get voucher_target_order => 'Đơn hàng';

  @override
  String get voucher_target_delivery => 'Giao hàng';

  @override
  String get voucher_name_required => 'Nhập tên voucher';

  @override
  String get voucher_text_too_long => 'Tối đa 255 ký tự';

  @override
  String get voucher_max_claim_required => 'Nhập số lượt nhận tối đa';

  @override
  String get voucher_max_claim_invalid => 'Nhập số nguyên lớn hơn 0';

  @override
  String get voucher_dates_required => 'Chọn cả ngày bắt đầu và ngày kết thúc';

  @override
  String get voucher_type_required => 'Chọn loại voucher';

  @override
  String get voucher_value_required => 'Nhập giá trị';

  @override
  String get voucher_value_invalid => 'Nhập số hợp lệ';

  @override
  String get voucher_distance_range =>
      'Khoảng cách phải lớn hơn 0 và tối đa 20';

  @override
  String get voucher_discount_positive => 'Số tiền giảm phải lớn hơn 0';

  @override
  String get voucher_percentage_range =>
      'Phần trăm phải lớn hơn 0 và tối đa 100';

  @override
  String get voucher_switch_tooltip => 'Bật hoặc tắt voucher';

  @override
  String get voucher_switched_on => 'Đã bật voucher';

  @override
  String get voucher_switched_off => 'Đã tắt voucher';

  @override
  String get voucher_switch_failed => 'Không đổi được trạng thái voucher';

  @override
  String get api_error_validation_failed =>
      'Vui lòng kiểm tra lại thông tin đã nhập';

  @override
  String get api_error_malformed_request => 'Không đọc được yêu cầu';

  @override
  String get api_error_sign_in_required => 'Vui lòng đăng nhập để tiếp tục';

  @override
  String get api_error_access_denied =>
      'Bạn không có quyền thực hiện thao tác này';

  @override
  String get api_error_endpoint_not_found =>
      'Tính năng này hiện không khả dụng';

  @override
  String get api_error_method_not_allowed =>
      'Tính năng này hiện không khả dụng';

  @override
  String get api_error_internal_error => 'Đã xảy ra lỗi';

  @override
  String api_error_field_required(Object field) {
    return 'Vui lòng nhập $field';
  }

  @override
  String api_error_field_too_long(Object field, Object max) {
    return '$field tối đa $max ký tự';
  }

  @override
  String api_error_value_must_be_positive(Object field) {
    return '$field phải lớn hơn 0';
  }

  @override
  String get api_error_invalid_date_range =>
      'Ngày bắt đầu phải trước ngày kết thúc';

  @override
  String api_error_date_in_past(Object field) {
    return '$field phải ở tương lai';
  }

  @override
  String get api_error_invalid_credentials => 'Email hoặc mật khẩu không đúng';

  @override
  String get api_error_account_disabled => 'Tài khoản này đã bị khóa';

  @override
  String get api_error_invalid_refresh_token =>
      'Phiên đăng nhập đã kết thúc. Vui lòng đăng nhập lại';

  @override
  String get api_error_refresh_token_expired =>
      'Phiên đăng nhập đã hết hạn. Vui lòng đăng nhập lại';

  @override
  String get api_error_email_already_exists => 'Email này đã được đăng ký';

  @override
  String get api_error_email_not_found =>
      'Không có tài khoản nào dùng email này';

  @override
  String get api_error_email_not_verified => 'Email này chưa được xác minh';

  @override
  String get api_error_local_credential_not_found =>
      'Tài khoản này không đăng nhập bằng mật khẩu';

  @override
  String get api_error_incorrect_old_password => 'Mật khẩu hiện tại không đúng';

  @override
  String get api_error_otp_invalid => 'Mã xác thực không đúng';

  @override
  String get api_error_otp_expired => 'Mã xác thực đã hết hạn';

  @override
  String get api_error_user_not_found => 'Không tìm thấy tài khoản';

  @override
  String get api_error_staff_not_found => 'Không tìm thấy nhân viên';

  @override
  String get api_error_address_not_found => 'Không tìm thấy địa chỉ';

  @override
  String get api_error_branch_not_found => 'Không tìm thấy chi nhánh';

  @override
  String get api_error_ingredient_not_found => 'Không tìm thấy nguyên liệu';

  @override
  String get api_error_product_not_found => 'Không tìm thấy sản phẩm';

  @override
  String get api_error_tag_not_found => 'Không tìm thấy thẻ';

  @override
  String get api_error_order_not_found => 'Không tìm thấy đơn hàng';

  @override
  String get api_error_order_item_not_found =>
      'Không tìm thấy một số món trong đơn hàng';

  @override
  String get api_error_complaint_not_found => 'Không tìm thấy khiếu nại';

  @override
  String get api_error_upload_not_found => 'Không tìm thấy tệp đã tải lên';

  @override
  String get api_error_voucher_not_found => 'Không tìm thấy voucher';

  @override
  String get api_error_ingredient_already_exists =>
      'Nguyên liệu này đã tồn tại';

  @override
  String get api_error_insufficient_stock => 'Không đủ nguyên liệu trong kho';

  @override
  String get api_error_tag_already_exists => 'Thẻ này đã tồn tại';

  @override
  String get api_error_excluded_branches_required =>
      'Hãy chọn các chi nhánh không bán món này';

  @override
  String get api_error_date_range_required =>
      'Hãy chọn cả ngày bắt đầu và ngày kết thúc';

  @override
  String get api_error_order_not_ready =>
      'Chưa thể đặt đơn hàng. Vui lòng kiểm tra lại';

  @override
  String get api_error_order_cannot_be_cancelled =>
      'Không thể hủy đơn hàng này nữa';

  @override
  String get api_error_order_status_change_not_allowed =>
      'Không thể chuyển đơn hàng sang trạng thái này';

  @override
  String get api_error_order_not_paid => 'Đơn hàng chưa được thanh toán';

  @override
  String get api_error_complaint_window_closed =>
      'Chỉ có thể khiếu nại trong vòng 24 giờ sau khi đặt hàng';

  @override
  String get api_error_review_empty => 'Chưa có đánh giá nào để gửi';

  @override
  String get api_error_review_duplicate_item =>
      'Một món được đánh giá nhiều lần';

  @override
  String api_error_review_rating_out_of_range(Object max, Object min) {
    return 'Điểm đánh giá phải từ $min đến $max';
  }

  @override
  String get api_error_review_order_not_completed =>
      'Chỉ đánh giá được đơn hàng đã hoàn thành';

  @override
  String get api_error_review_already_posted =>
      'Bạn đã đánh giá một số món này rồi';

  @override
  String api_error_unsupported_image_type(Object fileName) {
    return 'Định dạng ảnh của $fileName không được hỗ trợ';
  }

  @override
  String api_error_file_too_large(Object fileName, Object maxMb) {
    return '$fileName lớn hơn $maxMb MB';
  }

  @override
  String get api_error_upload_not_owned => 'Tệp tải lên này không phải của bạn';

  @override
  String get api_error_nothing_to_update => 'Không có gì để cập nhật';

  @override
  String get api_error_invalid_status => 'Trạng thái không hợp lệ';

  @override
  String get api_error_voucher_code_already_exists =>
      'Mã voucher này đã tồn tại';

  @override
  String get api_error_voucher_already_claimed => 'Bạn đã nhận voucher này rồi';

  @override
  String get api_error_voucher_claim_limit_reached =>
      'Voucher này đã hết lượt nhận';

  @override
  String get api_error_voucher_expired => 'Voucher này đã hết hạn';

  @override
  String get api_error_voucher_inactive => 'Voucher này hiện không hoạt động';

  @override
  String get api_error_voucher_not_owned => 'Voucher này không phải của bạn';

  @override
  String get api_error_voucher_not_usable => 'Không thể dùng voucher này';

  @override
  String get api_error_unsupported_voucher_type =>
      'Loại voucher này không được hỗ trợ';

  @override
  String get api_error_voucher_target_mismatch =>
      'Đối tượng áp dụng không khớp với loại voucher';

  @override
  String get api_error_invalid_voucher_params =>
      'Thiết lập voucher không hợp lệ';

  @override
  String get api_field_email => 'Email';

  @override
  String get api_field_password => 'Mật khẩu';

  @override
  String get api_field_oldPass => 'Mật khẩu hiện tại';

  @override
  String get api_field_newPass => 'Mật khẩu mới';

  @override
  String get api_field_displayName => 'Họ tên';

  @override
  String get api_field_phone => 'Số điện thoại';

  @override
  String get api_field_gender => 'Giới tính';

  @override
  String get api_field_name => 'Tên';

  @override
  String get api_field_description => 'Mô tả';

  @override
  String get api_field_address => 'Địa chỉ';

  @override
  String get api_field_longitude => 'Kinh độ';

  @override
  String get api_field_latitude => 'Vĩ độ';

  @override
  String get api_field_unit => 'Đơn vị';

  @override
  String get api_field_quantity => 'Số lượng';

  @override
  String get api_field_amount => 'Số lượng';

  @override
  String get api_field_unitPrice => 'Giá';

  @override
  String get api_field_tagIds => 'Thẻ';

  @override
  String get api_field_images => 'Hình ảnh';

  @override
  String get api_field_code => 'Mã voucher';

  @override
  String get api_field_voucherName => 'Tên voucher';

  @override
  String get api_field_maxClaim => 'Số lượt nhận tối đa';

  @override
  String get api_field_startAt => 'Ngày bắt đầu';

  @override
  String get api_field_endAt => 'Ngày kết thúc';

  @override
  String get api_field_comment => 'Nhận xét';

  @override
  String get api_field_orderItemId => 'Món trong đơn';

  @override
  String get api_field_fromLastDays => 'Số ngày';

  @override
  String get api_error_network =>
      'Không thể kết nối máy chủ. Hãy kiểm tra mạng';

  @override
  String get api_field_unknown => 'Trường này';

  @override
  String api_rule_required(Object field) {
    return 'Vui lòng nhập $field';
  }

  @override
  String get api_rule_email => 'Email không hợp lệ';

  @override
  String api_rule_size(Object field, Object max, Object min) {
    return '$field phải dài từ $min đến $max ký tự';
  }

  @override
  String api_rule_max_length(Object field, Object max) {
    return '$field tối đa $max ký tự';
  }

  @override
  String api_rule_min(Object field, Object value) {
    return '$field phải từ $value trở lên';
  }

  @override
  String api_rule_max(Object field, Object value) {
    return '$field không được quá $value';
  }

  @override
  String api_rule_positive(Object field) {
    return '$field phải lớn hơn 0';
  }

  @override
  String api_rule_invalid(Object field) {
    return '$field không hợp lệ';
  }

  @override
  String get voucher_other_order_selected =>
      'Đã chọn một voucher đơn hàng khác';

  @override
  String get voucher_other_delivery_selected =>
      'Đã chọn một voucher giao hàng khác';
}
