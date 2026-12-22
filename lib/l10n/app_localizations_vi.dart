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
  String get theme_system => 'Chủ đề hệ thống';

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
}
