part of'profile_widgets_imports.dart';
class BankAccountWidget extends StatelessWidget {
  const BankAccountWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.bankAccountIcon,
      text: "الحساب البنكي",
      onTap: () => AutoRouter.of(context).push(const BankAccountRoute()),
    );
  }
}
