import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/profile_enum.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/profile_edit_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/profile_edit_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart'; // adjust path
import 'package:shadcn_ui/shadcn_ui.dart';

class ProfileEditPage extends ConsumerStatefulWidget {
  const ProfileEditPage({super.key});

  @override
  ConsumerState<ProfileEditPage> createState() => _ProfileEditPageState();
}

class _ProfileEditPageState extends ConsumerState<ProfileEditPage> {
  UserInfoResponse? get userInfo => ref.read(authViewModelProvider).userInfo;

  final _formKey = GlobalKey<ShadFormState>();
  final _displayNameController = TextEditingController();
  final _phoneController = TextEditingController();

  static const _genderOptions = [
    AppSelectOption<GenderEnum>(value: GenderEnum.MALE, label: 'Male'),
    AppSelectOption<GenderEnum>(value: GenderEnum.FEMALE, label: 'Female'),
    AppSelectOption<GenderEnum>(value: GenderEnum.OTHERS, label: 'Other'),
  ];

  @override
  void initState() {
    super.initState();
    _displayNameController.text = userInfo?.displayName ?? '';
    _phoneController.text = userInfo?.phone ?? '';
  }

  @override
  void dispose() {
    _displayNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileEditViewModelProvider);

    return Scaffold(
      appBar: AppAppBar(title: 'Edit profile', leading: AppBackButton()),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: _buildForm(state),
        ),
      ),
    );
  }

  Widget _buildForm(ProfileEditState state) {
    final isSubmitting = state.status == ProfileSubmitStatus.submitting;

    return AppForm(
      formKey: _formKey,
      child: ShadCard(
        width: double.infinity,
        title: const Text('Personal info'),
        description: const Text('This is how others will see you.'),
        child: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppInputField(
                id: 'displayname',
                controller: _displayNameController,
                label: 'Display name',
                enable: !isSubmitting,
              ),
              const SizedBox(height: 16),
              AppInputField(
                id: 'phone',
                controller: _phoneController,
                label: 'Phone',
                keyboardInputType: TextInputType.phone,
                enable: !isSubmitting,
              ),
              const SizedBox(height: 16),
              AppSingleSelect(
                id: 'gender',
                label: 'Gender',
                options: _genderOptions,
                initialValue: userInfo?.gender,
              ),
              const SizedBox(height: 24),
              AppButton(
                variant: AppButtonVariant.primary,
                onPressed: _submit,
                child: isSubmitting
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: ShadTheme.of(
                            context,
                          ).colorScheme.primaryForeground,
                        ),
                      )
                    : const Text('Save changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
   
    final current = ref.read(profileEditViewModelProvider);
    if (current.status == ProfileSubmitStatus.submitting) return;

    final form = _formKey.currentState!;
    if (!form.saveAndValidate()) return;

    final values = form.value;
    final displayName = (values['displayname'] as String? ?? '').trim();
    final phone = (values['phone'] as String? ?? '').trim();
    final gender = values['gender'] as GenderEnum?;

    if (gender == null) {
      AppToast.error(context, title: 'Please select a gender');
      return;
    }

    await ref
        .read(profileEditViewModelProvider.notifier)
        .editProfile(displayName, phone, gender);

    if (!mounted) return;

    final result = ref.read(profileEditViewModelProvider);
    if (result.status == ProfileSubmitStatus.success) {
      AppToast.success(context, title: 'Profile updated');
      context.pop(true);
    } else {
      AppToast.error(context, title: 'Could not save your profile');
    }
  }
}
