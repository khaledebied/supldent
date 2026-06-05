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
          final buttonColor = selectedRole == UserRole.buyer
              ? colors.secondary
              : colors.accent;

          return Scaffold(
            backgroundColor: colors.background,
            body: Stack(
              children: [
                // Gradient background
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
                SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      children: [
                        // Scrollable header + cards
                        Expanded(
                          child: SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            child: Column(
                              children: [
                                SizedBox(height: 28.h),
                                // Brand icon
                                Container(
                                  width: 60.r,
                                  height: 60.r,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        colors.primary,
                                        colors.primaryLight,
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(18.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: colors.primary
                                            .withValues(alpha: 0.35),
                                        blurRadius: 16,
                                        offset: const Offset(0, 6),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.medical_information_rounded,
                                    color: Colors.white,
                                    size: 30.r,
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Text(
                                  s.roleSelectionTitle,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.s22_w700(
                                      color: colors.textColor),
                                ),
                                SizedBox(height: 6.h),
                                Text(
                                  s.roleSelectionSubtitle,
                                  textAlign: TextAlign.center,
                                  style: AppTextStyle.s14_w400(
                                      color: colors.subTextGreyColor),
                                ),
                                SizedBox(height: 22.h),
                                RoleCardWidget(
                                  role: UserRole.buyer,
                                  isSelected: selectedRole == UserRole.buyer,
                                  isOtherSelected:
                                      selectedRole == UserRole.seller,
                                  onTap: () => _controller
                                      .onRoleSelected(UserRole.buyer),
                                  icon: Icons.shopping_bag_rounded,
                                  title: s.roleBuyerTitle,
                                  subtitle: s.roleBuyerSubtitle,
                                  features: [
                                    s.roleBuyerFeature1,
                                    s.roleBuyerFeature2,
                                    s.roleBuyerFeature3,
                                  ],
                                ),
                                SizedBox(height: 12.h),
                                RoleCardWidget(
                                  role: UserRole.seller,
                                  isSelected: selectedRole == UserRole.seller,
                                  isOtherSelected:
                                      selectedRole == UserRole.buyer,
                                  onTap: () => _controller
                                      .onRoleSelected(UserRole.seller),
                                  icon: Icons.storefront_rounded,
                                  title: s.roleSellerTitle,
                                  subtitle: s.roleSellerSubtitle,
                                  features: [
                                    s.roleSellerFeature1,
                                    s.roleSellerFeature2,
                                    s.roleSellerFeature3,
                                  ],
                                ),
                                SizedBox(height: 16.h),
                              ],
                            ),
                          ),
                        ),
                        // Fixed button section — no layout shift
                        AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                          child: selectedRole != null
                              ? Padding(
                                  padding:
                                      EdgeInsets.only(bottom: 24.h, top: 8.h),
                                  child: FadeTransition(
                                    opacity: _controller.buttonOpacity,
                                    child: SlideTransition(
                                      position: _controller.buttonSlide,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(30.r),
                                          boxShadow: [
                                            BoxShadow(
                                              color: buttonColor
                                                  .withValues(alpha: 0.38),
                                              blurRadius: 16,
                                              offset: const Offset(0, 6),
                                            ),
                                          ],
                                        ),
                                        child: AppTextButton.maxCustom(
                                          text: s.roleContinue,
                                          bgColor: buttonColor,
                                          txtColor: colors.white,
                                          onPressed: () =>
                                              _controller.onContinue(
                                                  context, selectedRole),
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : SizedBox(height: 24.h),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
