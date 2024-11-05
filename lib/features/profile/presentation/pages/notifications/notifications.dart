part of 'notifications_imports.dart';

@RoutePage(name: "NotificationsRoute")
class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  late NotificationsController controller;

  @override
  void initState() {
    controller = NotificationsController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      appBar: const DefaultAppBar(title: "التنبيهات"),
      body: NotificationListWidget(controller: controller),
    );
  }
}
