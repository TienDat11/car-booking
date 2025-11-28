class ChatEvents {
  static const online = 'online';
  static const rooms = 'rooms';
  static const createRoom = 'createRoom';
  static const joinRoom = 'joinRoom';
  static const messages = 'messages';
  static const paginateRooms = 'paginateRooms';
  static const leaveRoom = 'leaveRoom';
  static const outMessages = 'out_messages';
  static const addMessage = 'addMessage';
  static const messageAdded = 'messageAdded';
  static const addFileMessage = 'addFileMessage';
  static const newRoom = 'newRoom';
  static const roomAddress = 'room-address';
}

class NotiEvents {
  static const showUserNotification = 'showUserNotification';
  static const markReadNotifications = 'markReadNotifications';
  static const userNotifications = 'user_notifications';
  static const markNotificationResults = 'mark_notification_results';
  static const newNotificationCount = 'new_notification_count';
  static const currentTrip = 'current_trip';
  static const newNotification = 'new_notification';
}

class TripEvents {
  static const updateTripStatus = 'updateTripStatus';
  static const currentTrip = 'current_trip';
  static const getCurrentTrip = 'getCurrentTrip';

  static const cancelTripDeposit = 'cancelTripDeposit';
  static const showTripDeposit = 'showTripDeposit';
  static const skipTripDeposit = 'skipTripDeposit';
  static const tripDeposit = 'trip_deposit';
  static const tripDepositNotification = 'trip_deposit_notification';

  static const tripDepositReminderPopup = 'trip_deposit_reminder_popup';
  static const tripDepositPopup = 'trip_deposit_popup';

  static const tripInstantPopup = 'trip_instant_popup';
  static const skipTripInstant = 'skipTripInstant';
  static const updateUserLocation = 'updateUserLocation';
  static const userLocation = 'user_location';
}
