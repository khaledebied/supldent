part of 'register_imports.dart';

class RegisterController {
  String? phone;
  final TextEditingController idController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();
  GenericBloc<List<UserTypeModel>> userTypesCubit =
      GenericBloc<List<UserTypeModel>>([]);
  GenericBloc<List<UserTypeModel>> politicalCubit =
      GenericBloc<List<UserTypeModel>>([]);
  GenericBloc<bool> isDisabledCubit = GenericBloc<bool>(false);

  /// [selectedUserType] is the selected user type from the dropdown
  UserTypeModel? selectedUserType;
  UserTypeModel? selectedPoliticalType;
  List<UserTypeModel> userTypes = [
    UserTypeModel(name: "قطاع حكومي", value: "user", isSelected: false),
    UserTypeModel(name: "قطاع خاص", value: "provider", isSelected: false),
  ];

  List<UserTypeModel> political = [
    UserTypeModel(name: "نعم", value: "yes", isSelected: false),
    UserTypeModel(name: "لا", value: "no", isSelected: true),
  ];

  void getTermsAndConditions() {}

  void onConfirmRegister(BuildContext context) {
    if (formKey.currentState!.validate()) {
      btnKey.currentState!.animateForward();
      Future.delayed(const Duration(seconds: 2), () {
        btnKey.currentState!.animateReverse();
        AutoRouter.of(context).push(NafathRoute(
          phone: phone ?? "",
          code: "80",
          isPolitician: selectedPoliticalType?.value == "yes" ? true : false,
        ));
      });
    }
  }

  // void isDisabledButton() {
  //   idController.text.isEmpty &&
  //       emailController.text.isEmpty &&
  //       selectedUserType == null &&
  //       selectedPoliticalType == null;
  //   isDisabledCubit.onUpdateData(true);
  // }

  Future<void> onClickTermsAndConditions(BuildContext context) async {

    await AppBottomSheets.showScrollableBodyFixedHeaderSheet(
        context: context,
        builder: (context) => const  TermsAndConditionsSheetView(data: "",));

  }
}

class UserTypeModel {
  final String name;
  final String value;
  bool? isSelected;

  UserTypeModel({
    required this.name,
    required this.value,
    this.isSelected = false,
  });
}
