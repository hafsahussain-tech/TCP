class EtaAlertSettings {
  final String passengerId;
  final String serviceId;
  final int alertBeforeMinutes;
  final bool isEnabled;

  const EtaAlertSettings({
    required this.passengerId,
    required this.serviceId,
    required this.alertBeforeMinutes,
    this.isEnabled = true,
  });
}
