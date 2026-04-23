import 'package:flutter/foundation.dart';
import '../models/audit_event.dart';
import '../models/dashboard_stats.dart';
import '../services/audit_api_service.dart';

class AuditProvider extends ChangeNotifier {
  final AuditApiService _apiService = AuditApiService();

  List<AuditEvent> _events = [];
  DashboardStats? _stats;
  bool _isLoading = false;
  String? _error;

  String? _selectedService;
  String? _selectedOutcome;

  List<AuditEvent> get events => _events;
  DashboardStats? get stats => _stats;

  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get selectedService => _selectedService;
  String? get selectedOutcome => selectedOutcome;

  Future<void> loadEvents() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _events = await _apiService.fetchEvents(
        serviceName: _selectedService,
        outcome: _selectedOutcome,
      );
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadStats() async {
    try {
      _stats = await _apiService.fetchStats();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void setServiceFilter(String? service) {
    _selectedService = service;
    loadEvents();
  }

  void _setOutcomeFilter(String? outcome) {
    _selectedOutcome = outcome;
    loadEvents();
  }

  Future<void> refresh() async {
    await Future.wait([loadEvents(), loadStats()]);
  }
}
