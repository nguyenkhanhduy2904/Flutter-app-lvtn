import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/state/auth_state.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_page/change_avatar_dialog.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/theme/app_colors.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_avatar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_dialog.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({super.key});

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authViewModelProvider);
    final user = state.userInfo;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppAppBar(title: l10n.user_profile),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user != null) ...[
            _ProfileHeader(
              state: state,
              user: user,
              onAvatarTap: _openAvatarForm,
            ),
            const SizedBox(height: 24),
          ],
          _MenuSection(
            title: l10n.user_account,
            children: [
              _MenuItem(
                icon: Icons.person_outline,
                label: l10n.editProfile,
                onPressed: () => context.push('/profile-edit'),
              ),
              if (user?.role == 'CUSTOMER')
                _MenuItem(
                  icon: Icons.maps_home_work_outlined,
                  label: l10n.user_address,
                  onPressed: () => context.push('/address-setting'),
                ),
            ],
          ),
          if (user != null) ...[
            const SizedBox(height: 24),
            _MenuSection(
              title: l10n.user_security,
              children: [
                if (user.isVerify)
                  _MenuItem(
                    icon: Icons.lock_outline,
                    label: l10n.change_password,
                    onPressed: () => context.push('/change-password'),
                  )
                else
                  _MenuItem(
                    icon: Icons.mark_email_unread_outlined,
                    label: l10n.verify_email_title,
                    onPressed: () => context.push('/verify-email'),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 24),
          _MenuSection(
            title: l10n.user_preferences,
            children: [
              _MenuItem(
                icon: Icons.language,
                label: l10n.user_language,
                onPressed: () => context.push('/language-setting'),
              ),
              _MenuItem(
                icon: Icons.brush_outlined,
                label: l10n.user_theme,
                onPressed: () => context.push('/theme-setting'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          AppButton(
            variant: AppButtonVariant.outline,
            onPressed: _confirmLogout,
            child: Text(
              l10n.user_logout,
              style: TextStyle(
                color: ShadTheme.of(context).colorScheme.destructive,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final confirmed = await AppDialog.show<bool>(
      context: context,
      builder: (dialogContext) => ShadDialog.alert(
        title: Text(dialogContext.l10n.logout_confirm_title),
        description: Text(dialogContext.l10n.logout_confirm_description),
        actions: [
          AppButton(
            variant: AppButtonVariant.outline,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(dialogContext.l10n.cancel),
          ),
          AppButton(
            variant: AppButtonVariant.destructive,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(dialogContext.l10n.user_logout),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    await ref.read(authViewModelProvider.notifier).logout();

    if (!mounted) return;

    context.go('/login');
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

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.state,
    required this.user,
    required this.onAvatarTap,
  });

  final AuthState state;
  final UserInfoResponse user;
  final VoidCallback onAvatarTap;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);
    final l10n = context.l10n;
    final phone = user.phone;
    // Staff info can linger from an earlier session, so check the role too.
    final branchName = user.role == 'STAFF'
        ? state.staffInfo?.branch.name
        : null;
    final roleLabel = switch (user.role) {
      'CUSTOMER' => l10n.role_customer,
      'STAFF' => l10n.role_staff,
      'ADMIN' => l10n.role_admin,
      _ => user.role,
    };

    return Column(
      children: [
        _EditableAvatar(imageUrl: user.avatarUrl, onTap: onAvatarTap),
        const SizedBox(height: 12),
        Text(
          user.displayName,
          style: theme.textTheme.h4,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        if (phone != null && phone.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(phone, style: theme.textTheme.muted),
        ],
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            ShadBadge.secondary(child: Text(roleLabel)),
            if (user.isVerify)
              ShadBadge(
                backgroundColor: theme.colorScheme.positive,
                hoverBackgroundColor: theme.colorScheme.positive,
                foregroundColor: theme.colorScheme.positiveForeground,
                child: Text(l10n.email_verified),
              )
            else
              ShadBadge(
                backgroundColor: theme.colorScheme.warning,
                hoverBackgroundColor: theme.colorScheme.warning,
                foregroundColor: theme.colorScheme.warningForeground,
                child: Text(l10n.email_not_verified),
              ),
          ],
        ),
        if (branchName != null) ...[
          const SizedBox(height: 8),
          Text(
            '${l10n.branch}: $branchName',
            style: theme.textTheme.muted,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}

class _EditableAvatar extends StatelessWidget {
  const _EditableAvatar({required this.imageUrl, required this.onTap});

  final String? imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = ShadTheme.of(context).colorScheme;

    return Semantics(
      button: true,
      label: context.l10n.changeAvatar,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Stack(
            children: [
              AppAvatar(
                image: imageUrl,
                placeholder: const Icon(Icons.person, size: 48),
                size: const Size(96, 96),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.background, width: 2),
                  ),
                  child: Icon(
                    Icons.camera_alt_outlined,
                    size: 16,
                    color: colors.primaryForeground,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuSection extends StatelessWidget {
  const _MenuSection({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Text(title, style: ShadTheme.of(context).textTheme.muted),
        ...children,
      ],
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = ShadTheme.of(context);

    return ShadItem.outline(
      onPressed: onPressed,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      media: Icon(icon, size: 24, color: theme.colorScheme.foreground),
      title: Text(
        label,
        style: theme.textTheme.large.copyWith(fontWeight: FontWeight.w500),
      ),
      actions: Icon(
        Icons.chevron_right,
        size: 20,
        color: theme.colorScheme.mutedForeground,
      ),
    );
  }
}
