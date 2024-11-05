part of 'notifications_widgets_imports.dart';

class NotificationItemWidget extends StatelessWidget {
  final NotificationsController controller;
  final NotificationDomain item;

  const NotificationItemWidget({
    super.key,
    required this.controller,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 8).h,
                  padding: const EdgeInsets.all(10).h,
                  decoration: BoxDecoration(
                    color: const Color(0xffDEF7FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item.time,
                    style: AppTextStyle.s10_w700(
                      color: context.colors.primary,
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 6,
                  start: -5,
                  child: Container(
                    width: 12,
                    height: 12,
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Color(0xff3FC1CB),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Gaps.hGap10,
            Expanded(
              child: Text(
                item.body,
                style: AppTextStyle.s11_w500(
                  color: context.colors.textColor,
                ),
              ),
            ),
            // Expanded(
            //   child: ReadMoreText(
            //     item.body,
            //     trimMode: TrimMode.Line,
            //     trimLines: 2,
            //     colorClickableText: Colors.red,
            //     trimCollapsedText: "المزيد",
            //     trimExpandedText: "الاقل",
            //     lessStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xffF19D48)),
            //     moreStyle: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: Color(0xffF19D48)),
            //   ),
            // ),
          ],
        ),
        const Divider(
          color: Color(0xffD3E1EA),
          thickness: 1,
          indent: 15,
          endIndent: 15,
        )
      ],
    );
  }
}
