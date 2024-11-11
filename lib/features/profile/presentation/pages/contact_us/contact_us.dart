part of'contact_us_imports.dart';
@RoutePage(name: 'ContactUsRoute')
class ContactUs extends StatefulWidget {
  const ContactUs({super.key});

  @override
  State<ContactUs> createState() => _ContactUsState();
}

class _ContactUsState extends State<ContactUs> {
  final ContactUsController controller = ContactUsController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const DefaultAppBar(title: "تواصل معنا"),
      body: Stack(
        alignment: Alignment.center,
        children: [
          const ContactUsBackgroundWidget(),
          Padding(
            padding: Dimens.listViewPadding,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ContactUsFormWidget(controller: controller),
                  Gaps.vGap20,
                  ContactUsButtonWidget(controller: controller),
                  Gaps.vGap10,
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
