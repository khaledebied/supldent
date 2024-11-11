part of'profile_widgets_imports.dart';
class CertificateWidget extends StatelessWidget {
  const CertificateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCardWidget(
      icon: Res.certificateIcon,
      text: "شهاده اللجنه الشرعيه",
      onTap: () async{
        showImageViewer(
            context,
            const AssetImage(Res.certificate),
            onViewerDismissed: () {});
      },
    );
  }
}
