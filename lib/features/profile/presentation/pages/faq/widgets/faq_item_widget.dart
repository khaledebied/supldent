part of 'faq_widgets_imports.dart';

class FaqItemWidget extends StatelessWidget {
  final FaqController controller;
  final int index;
  final List<FaqDomain> model;

  const FaqItemWidget({super.key, required this.controller, required this.index, required this.model});

  @override
  Widget build(BuildContext context) {
    var cubit = controller.faqBloc.state.data[index].selected;
    return Column(
      children: [
        Visibility(
          visible: cubit == false,
          replacement: Container(
            decoration: BoxDecoration(
              borderRadius: Dimens.borderRadius10PX,
              color: context.colors.white,
            ),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    controller.faqBloc.state.data[index].selected = !cubit;
                    controller.faqBloc.onUpdateData(controller.faqBloc.state.data);
                  },
                  child: Container(
                    height: 50.h,
                    padding: const EdgeInsets.symmetric(horizontal: 10).w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            model[index].question,
                            style: AppTextStyle.s12_w700(color: context.colors.textColor).copyWith(height: 1.3),
                          ),
                        ),
                        Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(5)),
                            color: Color(0xff3FC1CB),
                          ),
                          child: const Icon(
                            Icons.remove,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Gaps.vGap10,
                Text(
                  model[index].answer,
                  style: AppTextStyle.s11_w500(color: context.colors.answerColor).copyWith(height: 1.5),
                ),
              ],
            ),
          ),
          child: InkWell(
            onTap: () {
              controller.faqBloc.state.data[index].selected = !cubit;
              controller.faqBloc.onUpdateData(controller.faqBloc.state.data);
            },
            child: Container(
              height: 50.h,
              padding: const EdgeInsets.symmetric(horizontal: 10).w,
              decoration: BoxDecoration(
                // borderRadius: Dimens.borderRadius10PX,
                color: context.colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      model[index].question,
                      style: AppTextStyle.s12_w700(color: context.colors.textColor).copyWith(height: 1.3),
                    ),
                  ),
                  Container(
                    width: 30,
                    height: 30,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      color: Color(0xffF7F7FF),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Color(0xff6F6C90),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
