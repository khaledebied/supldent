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
          backgroundColor: colors.background,
          body: GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: Stack(
              children: [
                // Subtle gradient backdrop — same as login / role selection
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          colors.primary.withValues(alpha: 0.1),
                          colors.background,
                        ],
                        stops: const [0.0, 0.45],
                      ),
                    ),
                  ),
                ),
                // Top-right decorative circle
                Positioned(
                  top: -80.r,
                  right: -80.r,
                  child: Container(
                    width: 220.r,
                    height: 220.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.primary.withValues(alpha: 0.06),
                    ),
                  ),
                ),
                // Bottom-left decorative circle
                Positioned(
                  bottom: -60.r,
                  left: -60.r,
                  child: Container(
                    width: 180.r,
                    height: 180.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.secondary.withValues(alpha: 0.06),
                    ),
                  ),
                ),
                // Content
                SafeArea(
                  child: Column(
                    children: [
                      // Back button row
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 4.h),
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: IconButton(
                            onPressed: () => context.router.maybePop(),
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: colors.textColor,
                              size: 24.r,
                            ),
                          ),
                        ),
                      ),
                      // Scrollable form content
                      Expanded(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(height: 8.h),

                              // Role icon badge — gradient container
                              Container(
                                width: 72.r,
                                height: 72.r,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      colors.primary,
                                      colors.primaryLight,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(20.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: colors.primary
                                          .withValues(alpha: 0.30),
                                      blurRadius: 16,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  _isBuyer
                                      ? Icons.shopping_bag_rounded
                                      : Icons.storefront_rounded,
                                  color: Colors.white,
                                  size: 34.r,
                                ),
                              ),

                              SizedBox(height: 16.h),

                              Text(
                                t.completeProfileTitle,
                                style: AppTextStyle.s22_w700(
                                    color: colors.textColor),
                                textAlign: TextAlign.center,
                              ),

                              SizedBox(height: 8.h),

                              Text(
                                _isBuyer
                                    ? t.completeProfileBuyerSubtitle
                                    : t.completeProfileSellerSubtitle,
                                style: AppTextStyle.s14_w400(
                                    color: colors.subTextGreyColor),
                                textAlign: TextAlign.center,
                              ),

                              SizedBox(height: 32.h),

                              Form(
                                key: _pageController.formKey,
                                child: Column(
                                  children: [
                                    GenericTextField(
                                      controller:
                                          _pageController.nameController,
                                      fieldTypes: FieldTypes.normal,
                                      type: TextInputType.name,
                                      action: TextInputAction.next,
                                      label: t.completeProfileFullName,
                                      hint: t.completeProfileFullNameHint,
                                      prefixIcon: Icon(
                                          Icons.person_outline_rounded,
                                          color: colors.primary,
                                          size: 20.r),
                                      validate: (v) =>
                                          (v?.trim().isEmpty ?? true)
                                              ? t.completeProfileRequired
                                              : null,
                                    ),
                                    SizedBox(height: 16.h),
                                    GenericTextField(
                                      controller:
                                          _pageController.phoneController,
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
                                      validate: (v) =>
                                          (v?.trim().isEmpty ?? true)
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
                                        controller: _pageController
                                            .businessController,
                                        fieldTypes: FieldTypes.normal,
                                        type: TextInputType.text,
                                        action: TextInputAction.next,
                                        label: t.completeProfileBusinessName,
                                        hint: t.completeProfileBusinessHint,
                                        prefixIcon: Icon(
                                            Icons.business_rounded,
                                            color: colors.primary,
                                            size: 20.r),
                                        validate: (v) =>
                                            (v?.trim().isEmpty ?? true)
                                                ? t.completeProfileRequired
                                                : null,
                                      ),
                                      SizedBox(height: 16.h),
                                      GenericTextField(
                                        controller:
                                            _pageController.licenseController,
                                        fieldTypes: FieldTypes.normal,
                                        type: TextInputType.text,
                                        action: TextInputAction.done,
                                        label: t.completeProfileLicense,
                                        hint: t.completeProfileLicenseHint,
                                        prefixIcon: Icon(Icons.badge_outlined,
                                            color: colors.primary, size: 20.r),
                                        validate: (v) =>
                                            (v?.trim().isEmpty ?? true)
                                                ? t.completeProfileRequired
                                                : null,
                                      ),
                                    ],
                                  ],
                                ),
                              ),

                              SizedBox(height: 32.h),

                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: colors.primary
                                          .withValues(alpha: 0.35),
                                      blurRadius: 16,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: AsyncButton(
                                  text: t.completeProfileSubmit,
                                  bgColor: colors.primary,
                                  txtColor: colors.white,
                                  onPressed: () => _pageController.submit(
                                      isBuyer: _isBuyer),
                                ),
                              ),

                              SizedBox(height: 36.h),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
