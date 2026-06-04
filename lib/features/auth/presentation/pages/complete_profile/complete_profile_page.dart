part of 'complete_profile_page_imports.dart';

@RoutePage()
class CompleteProfilePage extends StatefulWidget {
  final UserRole role;

  const CompleteProfilePage({super.key, required this.role});

  @override
  State<CompleteProfilePage> createState() => _CompleteProfilePageState();
}

class _CompleteProfilePageState extends State<CompleteProfilePage> {
  late final CompleteProfilePageController _pageController;

  bool get _isBuyer => widget.role == UserRole.buyer;

  @override
  void initState() {
    super.initState();
    _pageController = CompleteProfilePageController()..init();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final t = Translate.s;

    return BlocProvider.value(
      value: _pageController.cubit,
      child: BlocListener<CompleteProfileCubit, BaseState<void>>(
        listener: (context, state) {
          if (state.isSuccess) _pageController.onSuccess(context, _isBuyer);
          if (state.isFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error?.message ?? t.something_went_wrong),
                backgroundColor: AppColors.of(context).snackBarRedError,
              ),
            );
          }
        },
        child: Scaffold(
          backgroundColor: colors.white,
          appBar: AppBar(
            backgroundColor: colors.white,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_rounded, color: colors.textColor),
              onPressed: () => context.router.maybePop(),
            ),
            title: Text(
              t.completeProfileTitle,
              style: AppTextStyle.s16_w700(color: colors.textColor),
            ),
          ),
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 24.h),

                  Image.asset(Res.removeBgLogo, width: 130.w),

                  SizedBox(height: 16.h),

                  Text(
                    t.completeProfileTitle,
                    style: AppTextStyle.s22_w700(color: colors.textColor),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 8.h),

                  Text(
                    _isBuyer
                        ? t.completeProfileBuyerSubtitle
                        : t.completeProfileSellerSubtitle,
                    style:
                        AppTextStyle.s14_w400(color: colors.subTextGreyColor),
                    textAlign: TextAlign.center,
                  ),

                  SizedBox(height: 32.h),

                  Form(
                    key: _pageController.formKey,
                    child: Column(
                      children: [
                        GenericTextField(
                          controller: _pageController.nameController,
                          fieldTypes: FieldTypes.normal,
                          type: TextInputType.name,
                          action: TextInputAction.next,
                          label: t.completeProfileFullName,
                          hint: t.completeProfileFullNameHint,
                          prefixIcon: Icon(Icons.person_outline_rounded,
                              color: colors.primary, size: 20.r),
                          validate: (v) => (v?.trim().isEmpty ?? true)
                              ? t.completeProfileRequired
                              : null,
                        ),

                        SizedBox(height: 16.h),

                        GenericTextField(
                          controller: _pageController.phoneController,
                          fieldTypes: FieldTypes.normal,
                          type: TextInputType.phone,
                          action: TextInputAction.next,
                          label: t.completeProfilePhone,
                          hint: t.completeProfilePhoneHint,
                          prefixIcon: Icon(Icons.phone_outlined,
                              color: colors.primary, size: 20.r),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          validate: (v) => (v?.trim().isEmpty ?? true)
                              ? t.completeProfileRequired
                              : null,
                        ),

                        SizedBox(height: 16.h),

                        if (_isBuyer)
                          BlocBuilder<GenericBloc<String?>,
                              GenericState<String?>>(
                            bloc: _pageController.specialtyCubit,
                            builder: (context, state) {
                              return SpecialtyDropdownWidget(
                                initialValue: state.data,
                                label: t.completeProfileSpecialty,
                                colors: colors,
                                items: [
                                  t.completeProfileDentist,
                                  t.completeProfileClinic,
                                  t.completeProfileStudent,
                                ],
                                onChanged: _pageController
                                    .specialtyCubit.onUpdateData,
                                validator: (v) => v == null
                                    ? t.completeProfileRequired
                                    : null,
                              );
                            },
                          ),

                        if (!_isBuyer) ...[
                          GenericTextField(
                            controller: _pageController.businessController,
                            fieldTypes: FieldTypes.normal,
                            type: TextInputType.text,
                            action: TextInputAction.next,
                            label: t.completeProfileBusinessName,
                            hint: t.completeProfileBusinessHint,
                            prefixIcon: Icon(Icons.business_rounded,
                                color: colors.primary, size: 20.r),
                            validate: (v) => (v?.trim().isEmpty ?? true)
                                ? t.completeProfileRequired
                                : null,
                          ),
                          SizedBox(height: 16.h),
                          GenericTextField(
                            controller: _pageController.licenseController,
                            fieldTypes: FieldTypes.normal,
                            type: TextInputType.text,
                            action: TextInputAction.done,
                            label: t.completeProfileLicense,
                            hint: t.completeProfileLicenseHint,
                            prefixIcon: Icon(Icons.badge_outlined,
                                color: colors.primary, size: 20.r),
                            validate: (v) => (v?.trim().isEmpty ?? true)
                                ? t.completeProfileRequired
                                : null,
                          ),
                        ],
                      ],
                    ),
                  ),

                  SizedBox(height: 40.h),

                  BlocBuilder<CompleteProfileCubit, BaseState<void>>(
                    builder: (context, state) {
                      return AppTextButton.maxPrimary(
                        text: t.completeProfileSubmit,
                        enabled: !state.isLoading,
                        onPressed: () =>
                            _pageController.submit(isBuyer: _isBuyer),
                      );
                    },
                  ),

                  SizedBox(height: 40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
