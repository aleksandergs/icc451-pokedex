library;

enum ServiceStatus { verifying, online, offline, unavailable }

enum SyncActivity { idle, syncing, failed }

/// Estado observable que alimenta el indicador global
class SyncState {
  const SyncState({
    this.service = ServiceStatus.verifying,
    this.activity = SyncActivity.idle,
    this.lastCheckedAt,
    this.simulateOutage = false,
  });

  /// Disponibilidad del servicio remoto
  final ServiceStatus service;

  /// Actividad de sincronización en curso
  final SyncActivity activity;

  /// Momento de la última comprobación de salud
  final DateTime? lastCheckedAt;

  final bool simulateOutage;

  bool get isVerifying => service == ServiceStatus.verifying;

  /// La API respondió: los datos remotos se consideran accesibles
  bool get isOnline => service == ServiceStatus.online;

  bool get isOffline => service == ServiceStatus.offline;

  /// Hay red pero la API no responde
  bool get isUnavailable => service == ServiceStatus.unavailable;

  bool get isSyncing => activity == SyncActivity.syncing;

  /// La última sincronización falló (se muestra en el indicador como aviso)
  bool get hasSyncError => activity == SyncActivity.failed;

  /// Si merece la pena intentar una petición remota.
  bool get canAttemptRemote => isOnline || isVerifying;

  SyncState copyWith({
    ServiceStatus? service,
    SyncActivity? activity,
    DateTime? lastCheckedAt,
    bool? simulateOutage,
  }) => SyncState(
    service: service ?? this.service,
    activity: activity ?? this.activity,
    lastCheckedAt: lastCheckedAt ?? this.lastCheckedAt,
    simulateOutage: simulateOutage ?? this.simulateOutage,
  );
}
