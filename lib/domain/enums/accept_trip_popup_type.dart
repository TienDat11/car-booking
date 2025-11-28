enum AcceptTripPopupType {
  ADMIN_POPUP('admin_popup'),
  DRIVER_POPUP('driver_popup'),
  DRIVER_GROUP('driver_group');

  const AcceptTripPopupType(this.value);

  final String value;

  static AcceptTripPopupType fromValue(String? value) {
    return AcceptTripPopupType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => AcceptTripPopupType.ADMIN_POPUP,
    );
  }
}
