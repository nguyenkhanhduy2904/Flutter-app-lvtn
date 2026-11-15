import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/view/login_page.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/view/register_page.dart';
import 'package:restaurant_app_fe/feature/branch/data/dto/response/branch_info_response.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/view/branch_list_page.dart';
import 'package:restaurant_app_fe/feature/branch/presentation/view/branch_form_page.dart';
import 'package:restaurant_app_fe/feature/home_page.dart';
import 'package:restaurant_app_fe/feature/ingredient/presentation/view/ingredient_list_page.dart';
import 'package:restaurant_app_fe/feature/product/data/dto/response/product_summary_response.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/product_list_page.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/product_form_page.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/tag_list_page.dart';
import 'package:restaurant_app_fe/feature/product/presentation/view/tag_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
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
      GoRoute(
        path: '/product',
        builder: (context, state) {
          final product = state.extra as ProductSummaryResponse?;

          return ProductFormPage(summary: product,);
        },
      ),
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
    ],
  );
});
