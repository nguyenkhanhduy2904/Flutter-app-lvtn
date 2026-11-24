import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:restaurant_app_fe/feature/auth/presentation/vm/auth_view_model.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/profile_enum.dart';
import 'package:restaurant_app_fe/feature/user/data/dto/user_info_response.dart';
import 'package:restaurant_app_fe/feature/user/presentation/state/profile_edit_state.dart';
import 'package:restaurant_app_fe/feature/user/presentation/view_model/profile_edit_view_model.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_app_bar.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_back_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_button.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_form.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_image_picker.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_input_field.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_section.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_select_option.dart';
import 'package:restaurant_app_fe/share/ui/new_component/app_single_select.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:go_router/go_router.dart';

class ProfileEditPage extends ConsumerStatefulWidget {
  const ProfileEditPage({super.key});
  @override
  ConsumerState<ProfileEditPage> createState() => _ProfileEditPageState();
}

class _ProfileEditPageState extends ConsumerState<ProfileEditPage> {
  // accessible from any method in this class
  UserInfoResponse? get userInfo => ref.read(authViewModelProvider).userInfo;
  final _formKey = GlobalKey<ShadFormState>();
  final displayNameController = TextEditingController();
  final phoneController = TextEditingController();
  List<XFile> _showcaseImages = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    displayNameController.text = userInfo?.displayName ?? "No data";
    phoneController.text = userInfo?.phone ?? "No data";
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(profileEditViewModelProvider);
    return Scaffold(
      appBar: AppAppBar(title: "Edit profile", leading: AppBackButton()),
      body: Column(children: [_buildForm(state, _formKey)]),
    );
  }
  

  Widget _buildForm(ProfileEditState state, GlobalKey<ShadFormState> formKey) {
    final options = [
      const AppSelectOption<GenderEnum>(value: GenderEnum.MALE, label: 'Male'),
      const AppSelectOption<GenderEnum>(
        value: GenderEnum.FEMALE,
        label: 'Female',
      ),
      const AppSelectOption<GenderEnum>(
        value: GenderEnum.OTHERS,
        label: 'Other',
      ),
    ];

    return AppForm(
      formKey: formKey,
      child: Column(
        children: [
          AppInputField(
            id: "displayname",
            controller: displayNameController,
            label: "Display name",
            initialValue: userInfo?.displayName,
            enable: !(state.status == ProfileSubmitStatus.submitting),
          ),
          AppInputField(
            id: "phone",
            controller: phoneController,
            label: "Phone",
            initialValue: userInfo?.phone,
            keyboardInputType: TextInputType.phone,
            enable: !(state.status == ProfileSubmitStatus.submitting),
          ),
          AppSingleSelect(
            id: "gender",
            label: "Gender",
            options: options,
            initialValue: userInfo?.gender,
          ),
          AppButton(
            variant: AppButtonVariant.primary,
            onPressed: () {
              _submit();
            },
            child: state.status == ProfileSubmitStatus.submitting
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
                : Text("Save Edit"),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    final form = _formKey.currentState!;

    if (!form.saveAndValidate()) return;

    final values = form.value;
    final displayName = (values['displayname'] as String).trim();
    final phone = (values['phone'] as String).trim();
    final gender = (values['gender'] as GenderEnum);

    await ref
        .read(profileEditViewModelProvider.notifier)
        .editProfile(displayName, phone, gender);

    if (!mounted) return;

    final currentState = ref.read(profileEditViewModelProvider);

    if (currentState.status == ProfileSubmitStatus.success) {
      context.pop(true);
    }
  }
}
