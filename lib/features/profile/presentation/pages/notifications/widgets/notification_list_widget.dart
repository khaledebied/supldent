part of 'notifications_widgets_imports.dart';

class NotificationListWidget extends StatelessWidget {
  final NotificationsController controller;

  const NotificationListWidget({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GenericBloc<List<NotificationDomain>>, GenericState<List<NotificationDomain>>>(
      bloc: controller.notificationBloc,
      builder: (context, state) {
        return ListView.separated(
          padding: Dimens.listViewPadding,
          itemCount: state.data.length,
          itemBuilder: (context, index) => NotificationItemWidget(
            controller: controller,
            item: state.data[index],
          ),
          separatorBuilder: (context, index) => Gaps.vGap10,
        );
      },
    );
  }
}
