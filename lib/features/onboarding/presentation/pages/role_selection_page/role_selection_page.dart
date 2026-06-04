part of 'role_selection_page_imports.dart';

@RoutePage()
class RoleSelectionPage extends StatefulWidget {
  const RoleSelectionPage({super.key});

  @override
  State<RoleSelectionPage> createState() => _RoleSelectionPageState();
}

class _RoleSelectionPageState extends State<RoleSelectionPage>
    with SingleTickerProviderStateMixin {
  late final RoleSelectionPageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = RoleSelectionPageController()..init(this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return BlocProvider.value(
      value: _controller.cubit,
      child: BlocBuilder<RoleSelectionCubit, GenericState<UserRole?>>(
        builder: (context, state) {
          final selectedRole = state.data;
          final s = Translate.s;
          return Scaffold(
            backgroundColor: colors.background,
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: 40.h),
                    Text(
                      s.roleSelectionTitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.s20_w700(color: colors.textColor),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      s.roleSelectionSubtitle,
                      textAlign: TextAlign.center,
                      style: AppTextStyle.s14_w400(
                          color: colors.subTextGreyColor),
                    ),
                    SizedBox(height: 32.h),
                    RoleCardWidget(
                      role: UserRole.buyer,
                      isSelected: selectedRole == UserRole.buyer,
                      isOtherSelected: selectedRole == UserRole.seller,
                      onTap: () => _controller.onRoleSelected(UserRole.buyer),
                      icon: Icons.shopping_cart_rounded,
                      title: s.roleBuyerTitle,
                      subtitle: s.roleBuyerSubtitle,
                      features: [
                        s.roleBuyerFeature1,
                        s.roleBuyerFeature2,
                        s.roleBuyerFeature3,
                      ],
                    ),
                    SizedBox(height: 16.h),
                    RoleCardWidget(
                      role: UserRole.seller,
                      isSelected: selectedRole == UserRole.seller,
                      isOtherSelected: selectedRole == UserRole.buyer,
                      onTap: () => _controller.onRoleSelected(UserRole.seller),
                      icon: Icons.storefront_rounded,
                      title: s.roleSellerTitle,
                      subtitle: s.roleSellerSubtitle,
                      features: [
                        s.roleSellerFeature1,
                        s.roleSellerFeature2,
                        s.roleSellerFeature3,
                      ],
                    ),
                    const Spacer(),
                    if (selectedRole != null)
                      FadeTransition(
                        opacity: _controller.buttonOpacity,
                        child: SlideTransition(
                          position: _controller.buttonSlide,
                          child: AppTextButton.maxCustom(
                            text: s.roleContinue,
                            bgColor: selectedRole == UserRole.buyer
                                ? colors.secondary
                                : colors.accent,
                            txtColor: colors.white,
                            onPressed: () =>
                                _controller.onContinue(context, selectedRole),
                          ),
                        ),
                      ),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
