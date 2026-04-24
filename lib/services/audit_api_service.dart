import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/audit_event.dart';
import '../models/dashboard_stats.dart';

class AuditApiService {
  final String baseUrl;

  AuditApiService({this.baseUrl = 'hhtp://10.0.2.2:8080'});

  Future<List<AuditEvent>> fetchEvents({
    String? serviceName,
    String? outcome,
    int page = 0,
    int size = 20,
  }) async {
    final queryParams = {
      'page': page.toString(),
      'size': size.toString(),
      if (serviceName != null) 'serviceName': serviceName,
      if (outcome != null) 'outcome': outcome,
    };

    final uri = Uri.http(
      baseUrl.replaceAll('http://', ''),
      '/api/events',
      queryParams,
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      final List content = json['content'];
      return content.map((e) => AuditEvent.fromJson(e)).toList();
    } else {
      throw Exception('Failed to fetch events : ${response.statusCode}');
    }
  }

  Future<DashboardStats> fetchStats() async {
    final uri = Uri.http(
      baseUrl.replaceAll('http://', ''),
      '/api/dashboard/stats',
    );

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return DashboardStats.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to fetch stats : ${response.statusCode}');
    }
  }
}
