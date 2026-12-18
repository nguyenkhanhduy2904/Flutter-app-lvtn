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
}
