import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/statistic/presentation/view_page/statistic_dashboard.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class AdminHomepage extends ConsumerStatefulWidget {
  const AdminHomepage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminHomepageState();
}

class _AdminHomepageState extends ConsumerState<AdminHomepage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;
  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    return Scaffold(
      appBar: AppAppBar(
        title: l10n.admin_page,
        leading: IconButton(
          onPressed: () {
            _openMenu();
          },
          icon: Icon(Icons.menu),
        ),
      ),
      body: const StatisticDashboard(),
    );
  }

  void _openMenu() {
    showShadSheet(
      context: context,
      side: ShadSheetSide.left,
      builder: (context) => ShadSheet(
        expandCrossSide: true,
        mainAxisAlignment: MainAxisAlignment.start,
        constraints: const BoxConstraints(maxWidth: 300),
        title: Text(l10n.admin_menu),
        scrollable: false,
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              Expanded(child: _buildMenu()),
              const Divider(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: _buildAdminInfoSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenu() {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton(
            alignment: MainAxisAlignment.start,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              context.push("/product-manage");
            },
            child: Text(l10n.manage_products),
          ),
          AppButton(
            alignment: MainAxisAlignment.start,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              context.push("/tag-manage");
            },
            child: Text(l10n.manage_tags),
          ),
          AppButton(
            alignment: MainAxisAlignment.start,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              context.push("/branch-manage");
            },
            child: Text(l10n.manage_branchs),
          ),
          AppButton(
            alignment: MainAxisAlignment.start,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              context.push("/ingredient-manage");
            },
            child: Text(l10n.manage_ingredients),
          ),
          AppButton(
            alignment: MainAxisAlignment.start,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              context.push("/staff-manage");
            },
            child: Text(l10n.manage_staffs),
          ),
          AppButton(
            alignment: MainAxisAlignment.start,
            variant: AppButtonVariant.ghost,
            onPressed: () {
              context.push("/voucher-manage");
            },
            child: Text(l10n.manage_vouchers),
          ),
          // AppButton(
          //   alignment: MainAxisAlignment.start,
          //   variant: AppButtonVariant.ghost,
          //   onPressed: () {},
          //   child: Text(l10n.manage_campaigns),
          // ),
        ],
      ),
    );
  }

  Widget _buildAdminInfoSection() {
    final info = ref.watch(authViewModelProvider);
    final auth = ref.read(authViewModelProvider.notifier);
    final userInfo = info.userInfo;

    return Row(
      children: [
        AppAvatar(placeholder: Icon(Icons.person)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                userInfo?.displayName.trim().isNotEmpty == true
                    ? userInfo!.displayName
                    : 'Administrator',
              ),
              Text(
                userInfo?.role ?? '',
                style: ShadTheme.of(context).textTheme.muted,
              ),
            ],
          ),
        ),
        ShadIconButton.ghost(
          icon: Icon(
            LucideIcons.settings,
            size: 18,
            color: ShadTheme.of(context).colorScheme.primary,
          ),
          onPressed: () {
            // TODO: setting
            context.push("/standalone-profile");
          },
        ),
        ShadIconButton.ghost(
          icon: Icon(
            LucideIcons.logOut,
            size: 18,
            color: ShadTheme.of(context).colorScheme.destructive,
          ),
          onPressed: () {
            auth.logout();
          },
        ),
      ],
    );
  }
}
