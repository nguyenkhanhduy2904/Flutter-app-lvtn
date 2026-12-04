import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/address/presentation/widget/test_widget_page.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/view/login_page.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/view/register_page.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/view/branch_list_page.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/view/branch_form_page.dart';
import 'package:restaurant_app_fe/feature/cart/presentation/view_page/cart_page.dart';
import 'package:restaurant_app_fe/feature/home_page.dart';
import 'package:restaurant_app_fe/feature/ingredient/new_presentation/view_page/ingredient_manage_page.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/view/ingredient_list_page.dart';
import 'package:restaurant_app_fe/feature/order/data/dto/request/order_preview_request.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_detail_page.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_history_page.dart';
import 'package:restaurant_app_fe/feature/order/presentation/view_page/order_preview_page.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/customer_homepage.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_create_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_detail_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_form_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/product_management_page.dart';
import 'package:restaurant_app_fe/feature/product/new_presentation/view_page/tag_management_page.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/product_list_page.dart';

import 'package:restaurant_app_fe/feature/product/presentation/view/tag_list_page.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/tag_page.dart';
import 'package:restaurant_app_fe/feature/showcase/presentation/view/widget_showcase_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/profile_edit_page.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/profile_page.dart';
import 'package:restaurant_app_fe/share/ui/new_component/specialize/main_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    // initialLocation: '/register',
    initialLocation: '/customer-home',

    // initialLocation: '/profile',
    // initialLocation: '/product-form',
    // initialLocation: '/test-search-address',
    routes: [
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
      // GoRoute(
      //   path: '/product',
      //   builder: (context, state) {
      //     final product = state.extra as ProductSummaryResponse?;

      //     return ProductFormPage(summary: product);
      //   },
      // ),
      // GoRoute(
      //   path: '/product',
      //   builder: (context, state) => const ProductFormPage(),
      // ),
      GoRoute(
        path: '/taglist',
        builder: (context, state) => const TagListPage(),
      ),
      GoRoute(
        path: '/branchlist',
        builder: (context, state) => const BranchListPage(),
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
        path: '/product-form',
        builder: (context, state) => const ProductCreatePage(),
      ),
      GoRoute(
        path: '/product-manage',
        builder: (context, state) => const ProductManagementPage(),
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
                builder: (_, __) =>
                    const Scaffold(body: Center(child: Text('Vouchers'))),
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
