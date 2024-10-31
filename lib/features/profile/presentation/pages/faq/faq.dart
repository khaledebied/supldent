part of'faq_imports.dart';

@RoutePage(name: 'FaqRoute')
class Faq extends StatefulWidget {
  const Faq({super.key});

  @override
  State<Faq> createState() => _FaqState();
}

class _FaqState extends State<Faq> {
  late FaqController controller;

  @override
  void initState() {
    controller = FaqController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const DefaultAppBar(title: "الاسئله الشائعه"),
      body: BlocBuilder<GenericBloc<List<FaqDomain>>, GenericState<List<FaqDomain>>>(
        bloc: controller.faqBloc,
        builder: (context, state) {
          return ListView.separated(
            padding: Dimens.listViewPadding,
            itemCount: state.data.length,
            itemBuilder: (context, index) {
              return FaqItemWidget(
                controller: controller,
                index: index,
                model: state.data,
              );
            },
            separatorBuilder: (context, index) => Gaps.vGap10,
          );
        },
      ),
    );
  }
}
