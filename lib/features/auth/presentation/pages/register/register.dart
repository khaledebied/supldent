part of 'register_imports.dart';

@RoutePage(name: "RegisterRoute")
class Register extends StatefulWidget {
  final String phone;
  const Register({super.key, required this.phone});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  RegisterController controller = RegisterController();

  @override
  void initState() {
    controller.phone = widget.phone;
    controller.userTypesCubit.onUpdateData(controller.userTypes);
    controller.politicalCubit.onUpdateData(controller.political);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffoldWidget(
        showLoginBGHeader: false,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomBackButtonWidget(
                  onTap: () =>
                      AutoRouter.of(context).push( EnterPhoneRoute())),
              Flexible(
                child: ListView(
                  children: [
                    Gaps.vGap20,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(Translate.s.register,
                          style: AppTextStyle.s24_w700(
                              color: context.colors.primary),
                          textAlign: TextAlign.start),
                    ),
                    Gaps.vGap32,
                    RegisterFieldsWidget(controller: controller),
                    Gaps.vGap50,
                    RegisterButtonWidget(controller: controller),
                    Gaps.vGap20,
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
