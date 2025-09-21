class NotificationSettings {
  bool collectionReminders;
  bool serviceAlerts;
  bool communityUpdates;

  NotificationSettings({
    this.collectionReminders = true,
    this.serviceAlerts = true,
    this.communityUpdates = false,
  });
}
