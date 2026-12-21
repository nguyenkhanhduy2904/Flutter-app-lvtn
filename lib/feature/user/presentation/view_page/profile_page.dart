import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/change_avatar_dialog.dart';
import 'package:restaurant_app_fe/l10n/app_localizations.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});
  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authViewModelProvider);
    return Scaffold(
      appBar: AppAppBar(title: l10n.user_profile),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [_buildAvatarSection(state), _buildOptionSection(state)],
        ),
      ),
    );
  }

  Widget _buildAvatarSection(AuthState state) {
    final theme = ShadTheme.of(context);
    final user = state.userInfo;
    final avatarUrl = user?.avatarUrl;
    debugPrint('Avatar URL: $avatarUrl');

    return Row(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              // Your onTap logic
              _openAvatarForm();
            },
            borderRadius: BorderRadius.circular(50),
            child: AppAvatar(
              image: avatarUrl,
              placeholder: const Icon(Icons.person, size: 48),
              size: const Size(100, 100),
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                user?.displayName ?? 'User placeholder',
                style: theme.textTheme.h4,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),
              Text(
                user?.role ?? 'PLACEHOLDER',
                style: theme.textTheme.muted,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: AppButton(
                  child: Text(context.l10n.edit),
                  variant: AppButtonVariant.primary,
                  onPressed: () {
                    context.push("/profile-edit");
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOptionSection(AuthState state) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          if (state.userInfo?.role == "CUSTOMER")
            _buildOptionItem(
              icon: Icons.maps_home_work_outlined,
              label: l10n.user_address,
              onPressed: () {
                context.push("/address-setting");
              },
            ),
          _buildOptionItem(
            icon: Icons.language,
            label: l10n.user_language,
            onPressed: () {
              context.push("/language-setting");
            },
          ),
          _buildOptionItem(
            icon: Icons.brush_outlined,
            label: l10n.user_theme,
            onPressed: () {
              context.push("/theme-setting");
            },
          ),
          _buildOptionItem(
            icon: Icons.logout,
            label: l10n.user_logout,
            color: Colors.red,
            showChevron: false,
            onPressed: () {
              _logOut();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildOptionItem({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    Color? color,
    bool showChevron = true,
  }) {
    final theme = ShadTheme.of(context);
    final itemColor = color ?? theme.colorScheme.foreground;

    return ShadItem.outline(
      onPressed: onPressed,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      media: Icon(icon, size: 24, color: itemColor),
      title: Text(
        label,
        style: theme.textTheme.large.copyWith(
          color: itemColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      actions: showChevron
          ? Icon(
              Icons.chevron_right,
              size: 20,
              color: theme.colorScheme.mutedForeground,
            )
          : null,
    );
  }

  void _logOut() {
    ref.read(authViewModelProvider.notifier).logout();
    context.go("/login");
  }

  Future<void> _openAvatarForm() async {
    final avatarUrl = await AppDialog.show<String>(
      context: context,
      builder: (_) => const ChangeAvatarDialog(),
    );

    if (!mounted || avatarUrl == null) return;

    ref.read(authViewModelProvider.notifier).updateAvatar(avatarUrl);
  }
}
