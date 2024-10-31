part of 'bank_account_imports.dart';

@RoutePage(name: 'BankAccountRoute')
class BankAccount extends StatefulWidget {
  const BankAccount({super.key});

  @override
  State<BankAccount> createState() => _BankAccountState();
}

class _BankAccountState extends State<BankAccount> {
  late final BankAccountController controller;

  @override
  void initState() {
    controller = BankAccountController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const DefaultAppBar(title: "الحساب البنكي"),
      body: BlocBuilder<GenericBloc<List<BankAccountDomain>>, GenericState<List<BankAccountDomain>>>(
        bloc: controller.bankAccountBloc,
        builder: (context, state) {
          return ListView.separated(
            padding: const EdgeInsets.only(left: 16, right: 16, top: 16, bottom: 100).w,
            itemCount: state.data.length,
            itemBuilder: (context, index) => BankAccountListWidget(
              controller: controller,
              model: state.data[index],
            ),
            separatorBuilder: (context, index) {
              return Gaps.vGap10;
            },
          );
        },
      ),
      /// TODO: this will use it later when fetch data from api and when api return empty list
      // body: Container(
      //   margin: const EdgeInsets.symmetric(horizontal: 16).w,
      //   alignment: Alignment.center,
      //   width: MediaQuery.of(context).size.width * 0.9,
      //   height: MediaQuery.of(context).size.height * 0.3,
      //   decoration: BoxDecoration(
      //     borderRadius: BorderRadius.circular(20),
      //     gradient: const LinearGradient(
      //       colors: [
      //         Color(0xffF8FBFC),
      //         Color(0xffD3E1EA),
      //       ],
      //       begin: Alignment.bottomLeft,
      //       end: Alignment.topRight,
      //     ),
      //   ),
      //   // margin: const EdgeInsets.symmetric(vertical: 50),
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     crossAxisAlignment: CrossAxisAlignment.center,
      //     children: [
      //       Image.asset(
      //         Res.noBankAccount,
      //         scale: 3,
      //       ),
      //       Gaps.vGap10,
      //       Text(
      //         "لا يوجد حسابات بنكية مضافة",
      //         style: AppTextStyle.s14_w500(
      //           color: context.colors.textColor,
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
      floatingActionButton: AddBankAccountButtonWidget(controller: controller),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
