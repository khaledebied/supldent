part of 'notifications_imports.dart';

class NotificationsController {
  NotificationsController() {
    notificationBloc.onUpdateData(lst);
  }

  final GenericBloc<List<NotificationDomain>> notificationBloc = GenericBloc([]);

  final List<NotificationDomain> lst = [
    NotificationDomain(
      body: "نظرًا لعدم تمديد الطلب خلال X ساعة، تم إلغاء طلبك",
      time: "10:50 PM",
    ),
    NotificationDomain(
      body: "اشعار جديد",
      time: "12:34 AM",
    ),
    NotificationDomain(
      body: "نظرًا لعدم تمديد الطلب خلال X ساعة، تم إلغاء طلبك",
      time: "01:42 AM",
    ),
    NotificationDomain(
      body: "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s",
      time: "10:50 PM",
    ),
    NotificationDomain(
      body: "اشعار جديد",
      time: "03:50 AM",
    ),
    NotificationDomain(
      body: "اشعار جديد",
      time: "02:50 PM",
    ),
    NotificationDomain(
      body: "نظرًا لعدم تمديد الطلب خلال X ساعة، تم إلغاء طلبك",
      time: "11:50 AM",
    ),
    NotificationDomain(
      body: "اشعار جديد",
      time: "00:00 PM",
    ),
  ];
}
