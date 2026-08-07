void main() {
  NotificationService service = NotificationService([
    "Hello!",
    "System Update!",
  ]);
  service.brodcast();
}

mixin Notifiable {
  void sendNotification(String message) {
    print("$message");
  }
}

class User with Notifiable {
  void userNotif(String n) {
    sendNotification("User Notificatio: $n");
  }
}

class Admin with Notifiable {
  void adminNotif(String n) {
    sendNotification("Admin Notificatio: $n");
  }
}

class Guest {
  void notNotifible() {
    print("i am guest");
  }
}

class NotificationService {
  List<Notifiable> notif = [User(), Admin()];
  List<String> notification;
  NotificationService(this.notification);

  void brodcast() {
    for (int i = 0; i < notification.length; i++) {
      for (int j = 0; j < notif.length; j++) {
        var current = notif[j];
        if (current is User) {
          current.userNotif(notification[i]);
        } else if (current is Admin) {
          current.adminNotif(notification[i]);
        }
      }
    }
  }
}
