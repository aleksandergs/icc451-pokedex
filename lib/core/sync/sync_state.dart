enum ConnectionStatus { online, offline }

class SyncState {
  const SyncState({this.connection = ConnectionStatus.offline});

  final ConnectionStatus connection;

  bool get isOnline => connection == ConnectionStatus.online;

  SyncState copyWith({ConnectionStatus? connection}) =>
      SyncState(connection: connection ?? this.connection);
}
