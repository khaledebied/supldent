part of'forget_id_page_imports.dart';
class ForgetIdPageController{
  final TextEditingController idController = TextEditingController();
  final TextEditingController expireController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();


  void showDatePicker(BuildContext context) {
    DateHelper.iosDatePicker(context,
         (date) {
           expireController.text= DateHelper.getFormattedDate(date!);
         },
        "تاريخ الانتهاء",);
  }


}