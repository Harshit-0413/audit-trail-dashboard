class AuditEvent {
  final String id;
  final String serviceName;
  final String eventType;
  final String? actorId;
  final String? resourceId;
  final String outcome;
  final String correlationId;
  final DateTime timestamp;
  final String? ipAddress;
  final Map<String, dynamic> metadata;

  AuditEvent({
    required this.id,
    required this.serviceName,
    required this.eventType,
    this.actorId,
    this.resourceId,
    required this.outcome,
    required this.correlationId,
    required this.timestamp,
    this.ipAddress,
    required this.metadata,
  });

  factory AuditEvent.fromJson(Map<String, dynamic> json) {
    return AuditEvent(
      id: json['id'],
      serviceName: json['serviceName'],
      eventType: json['eventType'],
      actorId: json['actorId'],
      resourceId: json['resourceId'],
      outcome: json['outcome'] ?? 'INFO',
      correlationId: json['correlationId'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
      ipAddress: json['ipAddress'],
      metadata: json['metadata'] ?? {},
    );
  }
}
