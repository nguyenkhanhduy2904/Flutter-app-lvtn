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
import 'package:restaurant_app_fe/share/ui/new_component/app_toast.dart';
import 'package:restaurant_app_fe/share/validator/phone_validators.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:restaurant_app_fe/l10n/l10n_ext.dart';
import 'package:restaurant_app_fe/share/validator/auth_validators.dart';

class ProfileEditPage extends ConsumerStatefulWidget {
  const ProfileEditPage({super.key});

  @override
  ConsumerState<ProfileEditPage> createState() => _ProfileEditPageState();
}

class _ProfileEditPageState extends ConsumerState<ProfileEditPage> {
  /// The values the page opened with, to tell whether anything changed.
  late final UserInfoResponse? _initialUser;

  final _formKey = GlobalKey<ShadFormState>();
  final _displayNameController = TextEditingController();
  final _phoneController = TextEditingController();
  GenderEnum? _gender;

  @override
  void initState() {
    super.initState();
    _initialUser = ref.read(authViewModelProvider).userInfo;
    _displayNameController.text = _initialUser?.displayName ?? '';
    _phoneController.text = _initialUser?.phone ?? '';
    _gender = _initialUser?.gender;
  }

  @override
  void dispose() {
    _displayNameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  bool get _hasChanges =>
      _displayNameController.text.trim() !=
          (_initialUser?.displayName ?? '').trim() ||
      _phoneController.text.trim() != (_initialUser?.phone ?? '').trim() ||
      _gender != _initialUser?.gender;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileEditViewModelProvider);
    final isSubmitting = state.status == ProfileSubmitStatus.submitting;

    return Scaffold(
      appBar: AppAppBar(
        title: context.l10n.editProfile,
        leading: AppBackButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: AppForm(
            formKey: _formKey,
            child: ShadCard(
              width: double.infinity,
              title: Text(context.l10n.personalInfo),
              description: Text(context.l10n.thisIsHowOthers),
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 16,
                  children: [
                    AppInputField(
                      id: 'displayname',
                      controller: _displayNameController,
                      label: context.l10n.displayname,
                      enable: !isSubmitting,
                      validator: (value) =>
                          AuthValidators.required(context.l10n, value),
                    ),
                    AppInputField(
                      id: 'phone',
                      controller: _phoneController,
                      label: context.l10n.phone,
                      keyboardInputType: TextInputType.phone,
                      enable: !isSubmitting,
                      validator: _validatePhone,
                    ),
                    AppSingleSelect<GenderEnum>(
                      id: 'gender',
                      label: context.l10n.gender,
                      options: [
                        AppSelectOption(
                          value: GenderEnum.MALE,
                          label: context.l10n.gender_male,
                        ),
                        AppSelectOption(
                          value: GenderEnum.FEMALE,
                          label: context.l10n.gender_female,
                        ),
                        AppSelectOption(
                          value: GenderEnum.OTHERS,
                          label: context.l10n.gender_other,
                        ),
                      ],
                      initialValue: _initialUser?.gender,
                      enabled: !isSubmitting,
                      validator: (value) => value == null
                          ? context.l10n.pleaseSelectAGender
                          : null,
                      onChanged: (value) => setState(() => _gender = value),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: ListenableBuilder(
                        listenable: Listenable.merge([
                          _displayNameController,
                          _phoneController,
                        ]),
                        builder: (context, _) => AppButton(
                          variant: AppButtonVariant.primary,
                          enable: !isSubmitting && _hasChanges,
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
                              : Text(context.l10n.saveChanges),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Empty is fine only for an account without a phone: the update cannot
  /// remove one that is already saved.
  String? _validatePhone(String? value) {
    final phone = (value ?? '').trim();
    if (phone.isEmpty) {
      return (_initialUser?.phone ?? '').isEmpty
          ? null
          : context.l10n.field_required;
    }
    return normalizeVnPhone(phone) == null ? context.l10n.invalid_phone : null;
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

    await ref
        .read(profileEditViewModelProvider.notifier)
        .editProfile(displayName, phone, gender);

    if (!mounted) return;

    final result = ref.read(profileEditViewModelProvider);
    if (result.status == ProfileSubmitStatus.success) {
      AppToast.success(context, title: context.l10n.profileUpdated);
      context.pop(true);
    } else {
      AppToast.error(context, title: context.l10n.couldNotSaveYour);
    }
  }
}
