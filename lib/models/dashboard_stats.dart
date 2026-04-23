class DashboardStats {
  final int totalEvents;
  final Map<String, int> byOutcome;
  final int last24Hours;
  final Map<String, String> serviceActivity;

  DashboardStats({
    required this.totalEvents,
    required this.byOutcome,
    required this.last24Hours,
    required this.serviceActivity,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    return DashboardStats(
      totalEvents: json['totalEvents'] ?? 0,
      byOutcome: Map<String, int>.from(json['byOutcome'] ?? {}),
      last24Hours: json['last24Hours'] ?? 0,
      serviceActivity: Map<String, String>.from(json['serviceActivity'] ?? {}),
    );
  }
}
