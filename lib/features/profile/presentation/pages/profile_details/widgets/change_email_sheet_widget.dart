part of 'profile_details_widgets_imports.dart';

class ChangeEmailSheetWidget extends StatelessWidget {
  const ChangeEmailSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Gaps.vGap15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "تعديل البريد الالكتروني",
                style: AppTextStyle.s16_w700(
                  color: context.colors.textColor,
                ),
              ),
              InkWell(
                onTap: () => Navigator.of(context).pop(),
                child: Icon(
                  Icons.close,
                  size: 25,
                  color: context.colors.textColor,
                ),
              ),
            ],
          ),
          Gaps.vGap32,
          Text(
            "البريد الإلكتروني",
            style: AppTextStyle.s12_w500(
              color: context.colors.textColor,
            ),
          ),
          Gaps.vGap10,
          GenericTextField(
            fieldTypes: FieldTypes.normal,
            type: TextInputType.emailAddress,
            action: TextInputAction.done,
            validate: (value) => value!.validateEmail(),
            fillColor: context.colors.white,
          ),
          Gaps.vGap20,
          AppTextButton.maxPrimary(text: "تعديل",enabled: false,)
        ],
      ),
    );
  }
}
