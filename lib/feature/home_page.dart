import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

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
    return Center(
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
              context.go('/tag');
            },
            child: Text("Go to tag ->"),
          ),
          TextButton(
            onPressed: () {
              context.go('/branch');
            },
            child: Text("Go to branch ->"),
          ),
          TextButton(
            onPressed: () {
              context.go('/ingredientlist');
            },
            child: Text("Go to ingredient ->"),
          ),
          TextButton(
            onPressed: () {
              context.go('/product');
            },
            child: Text("Go to product ->"),
          ),
          TextButton(
            onPressed: () {
              context.go('/productlist');
            },
            child: Text("Go to product list ->"),
          ),
          TextButton(
            onPressed: () {
              context.go('/taglist');
            },
            child: Text("Go to Tag list ->"),
          ),
          TextButton(
            onPressed: () {
              context.go('/branchlist');
            },
            child: Text("Go to branch list ->"),
          ),
          TextButton(
            onPressed: () {
              context.go('/widget-showcase');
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
        ],
      ),
    );
  }
}
