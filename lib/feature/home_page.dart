import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody(context));
  }

  AppBar _buildAppBar() {
    return AppBar(title: const Text("You are in Home Page"));
  }

  Widget _buildBody(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                context.push('/register');
              },
              child: Text("Go to register ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/login');
              },
              child: Text("Go to login ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/tag');
              },
              child: Text("Go to tag ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/branch');
              },
              child: Text("Go to branch ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/ingredientlist');
              },
              child: Text("Go to ingredient ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/product');
              },
              child: Text("Go to product ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/productlist');
              },
              child: Text("Go to product list ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/taglist');
              },
              child: Text("Go to Tag list ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/branchlist');
              },
              child: Text("Go to branch list ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/widget-showcase');
              },
              child: Text("Go to widget showcase ->"),
            ),

            TextButton(
              onPressed: () {
                context.push('/tag-manage');
              },
              child: Text("Go to tag manage ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/ingredient-manage');
              },
              child: Text("Go to ingredient manage ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/product-form');
              },
              child: Text("Go to product form ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/product-manage');
              },
              child: Text("Go to product manage ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/voucher-create');
              },
              child: Text("Go to voucher create ->"),
            ),
            TextButton(
              onPressed: () {
                context.push('/managing-branch-order');
              },
              child: Text("Go to managing branch order ->"),
            ),
            

          ],
        ),
      ),
    );
  }
}
