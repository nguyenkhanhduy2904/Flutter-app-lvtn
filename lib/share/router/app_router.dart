import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/test_widget_page.dart';
import 'package:restaurant_app_fe/feature/admin/admin_homepage.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/view/forgot_password_page.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/view/login_page.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/view/register_page.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/view/branch_list_page.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/view/branch_form_page.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/view/branch_management_page.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_page/cart_page.dart';
import 'package:restaurant_app_fe/feature/home_page.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/branch_ingredient_manage_page.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/ingredient_manage_page.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/view/ingredient_list_page.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/response/order2_item_dto.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_detail_page.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_history_page.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_preview_page.dart';
import 'package:restaurant_app_fe/feature/staff/staff_homepage.dart';
import 'package:restaurant_app_fe/feature/staff/staff_order_detail_page.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/customer_homepage.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_create_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_detail_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/state/product_create_state.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_edit_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_form_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_management_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_management_page.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/product_list_page.dart';

import 'package:restaurant_app_fe/feature/product/presentation/view/tag_list_page.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/tag_page.dart';
import 'package:restaurant_app_fe/feature/review/presentation/view/post_review_page.dart';
import 'package:restaurant_app_fe/feature/showcase/presentation/view/widget_showcase_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/address_setting.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/create_new_staff_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/language_setting_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/profile_edit_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/profile_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/change_password_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/verify_email_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/staff_management_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/theme_setting_page.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_page/choose_voucher_list_view_page.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_page/create_voucher_view_page.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_page/my_voucher_list_view_page.dart';
import 'package:restaurant_app_fe/feature/voucher/presentation/view_page/voucher_management_view_page.dart';
import 'package:restaurant_app_fe/share/router/router_refresh_notifier.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/main_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final refreshNotifier = RouterRefreshNotifier(ref);
  ref.onDispose(refreshNotifier.dispose);

  return GoRouter(
    initialLocation: '/loading',
    refreshListenable: refreshNotifier,

    redirect: (context, state) {
      final auth = ref.read(authViewModelProvider);

      final location = state.matchedLocation;

      if (auth.authStatus == AuthStatus.loading) {
        return location == '/loading' ? null : '/loading';
      }

      if (auth.authStatus == AuthStatus.unauthenticate) {
        if (location == '/login' ||
            location == '/register' ||
            location == '/forgot-password') {
          return null;
        }

        return '/login';
      }

      final role = auth.userInfo?.role;

      final homeLocation = switch (role) {
        'CUSTOMER' => '/customer-home',
        'STAFF' => '/staff-homepage',
        'ADMIN' => '/admin-home',
        _ => '/login',
      };

      if (location == '/loading' ||
          location == '/login' ||
          location == '/register') {
        return homeLocation;
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/loading',
        builder: (context, state) =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
      ),
      GoRoute(
        path: '/admin-home',
        builder: (context, state) => const AdminHomepage(),
      ),

      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(
        path: '/widget-showcase',
        builder: (context, state) => const WidgetShowcasePage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(path: '/tag', builder: (context, state) => const TagPage()),
      GoRoute(
        path: '/branch',
        builder: (context, state) {
          final branch = state.extra as BranchInfoResponse?;

          return BranchFormPage(branch: branch);
        },
      ),
      GoRoute(
        path: '/ingredientlist',
        builder: (context, state) => const IngredientListPage(),
      ),

      GoRoute(
        path: '/taglist',
        builder: (context, state) => const TagListPage(),
      ),
      GoRoute(
        path: '/branch-manage',
        builder: (context, state) => const BranchManagementPage(),
      ),
      GoRoute(
        path: '/productlist',
        builder: (context, state) => const ProductListPage(),
      ),
      GoRoute(
        path: '/tag-manage',
        builder: (context, state) => const TagManagementPage(),
      ),
      GoRoute(
        path: '/ingredient-manage',
        builder: (context, state) => const IngredientManagePage(),
      ),
      GoRoute(
        path: '/branch-ingredient-manage',
        builder: (context, state) => const BranchIngredientManagePage(),
      ),
      GoRoute(
        path: '/product-form',
        builder: (context, state) => const ProductCreatePage(),
      ),
      GoRoute(
        path: '/product-form/:id/:section',
        builder: (context, state) => ProductEditPage(
          productId: state.pathParameters['id']!,
          section: ProductCreateStep.values.byName(
            state.pathParameters['section']!,
          ),
        ),
      ),
      GoRoute(
        path: '/product-manage',
        builder: (context, state) => const ProductManagementPage(),
      ),
      GoRoute(
        path: '/voucher-manage',
        builder: (context, state) => const VoucherManagementViewPage(),
      ),
      GoRoute(
        path: '/staff-manage',
        builder: (context, state) => const StaffManagementPage(),
      ),
      GoRoute(
        path: '/staff-homepage',
        builder: (context, state) => const StaffHomepage(),
      ),
      GoRoute(
        path: '/create-staff',
        builder: (context, state) => const CreateNewStaffPage(),
      ),
      GoRoute(
        path: '/profile-edit',
        builder: (context, state) => const ProfileEditPage(),
      ),
      GoRoute(path: '/cart', builder: (context, state) => const CartPage()),

      GoRoute(
        path: '/order_preview',
        builder: (context, state) {
          final request = state.extra as OrderPreviewRequest;

          return OrderPreviewPage(initialRequest: request);
        },
      ),
      GoRoute(
        path: '/order/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return OrderDetailPage(orderId: id);
        },
      ),

      GoRoute(
        path: '/staff/order/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return StaffOrderDetailPage(orderId: id);
        },
      ),

      GoRoute(
        path: '/product/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;

          return ProductDetailPage(productId: id);
        },
      ),
      GoRoute(
        path: '/test-search-address',
        builder: (context, state) => const TestWidgetPage(),
      ),
      GoRoute(
        path: '/voucher-create',
        builder: (context, state) => const CreateVoucherViewPage(),
      ),
      GoRoute(
        path: '/voucher-picker',
        builder: (context, state) => const ChooseVoucherListViewPage(),
      ),

      GoRoute(
        path: '/verify-email',
        builder: (context, state) => const VerifyEmailPage(),
      ),
      GoRoute(
        path: '/change-password',
        builder: (context, state) => const ChangePasswordPage(),
      ),
      GoRoute(
        path: '/language-setting',
        builder: (context, state) => const LanguageSettingPage(),
      ),
      GoRoute(
        path: '/theme-setting',
        builder: (context, state) => const ThemeSettingPage(),
      ),
      GoRoute(
        path: '/address-setting',
        builder: (context, state) => const AddressSetting(),
      ),
      GoRoute(
        path: '/post-review',
        builder: (context, state) {
          final items = state.extra as List<Order2ItemDto>? ?? const [];
          return PostReviewPage(items: items);
        },
      ),
      GoRoute(
        path: '/standalone-profile',
        builder: (_, __) => const ProfilePage(),
      ),

      // GoRoute(
      //   path: '/customer-homepage',
      //   builder: (context, state) => const CustomerHomepage(),
      // ),
      // GoRoute(
      //   path: '/profile',
      //   builder: (context, state) => const ProfilePage(),
      // ),
      // ---- new: bottom-nav shell ----
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/customer-home',
                builder: (_, __) => const CustomerHomepage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/vouchers',
                builder: (_, __) => const MyVoucherListViewPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/orders',
                builder: (_, __) => const OrderHistoryPage(),
              ),
            ],
          ),
          // StatefulShellBranch(routes: [
          //   GoRoute(path: '/vouchers', builder: (_, __) => const VoucherPage()),
          // ]),
          // StatefulShellBranch(routes: [
          //   GoRoute(path: '/orders', builder: (_, __) => const OrderHistoryPage()),
          // ]),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                builder: (_, __) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
});
