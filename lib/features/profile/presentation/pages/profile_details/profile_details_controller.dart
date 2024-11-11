part of'profile_details_imports.dart';
class ProfileDetailsController{
  final GenericBloc<bool> oldPassBloc = GenericBloc(false);
  final GenericBloc<bool> newPassBloc = GenericBloc(false);
  final GenericBloc<bool> confirmNewPassBloc = GenericBloc(false);

  final TextEditingController oldPassword = TextEditingController();
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmNewPassword = TextEditingController();
}