import 'package:audit_trail_ui/providers/audit_provider.dart';
import 'package:audit_trail_ui/theme/app_theme.dart';
import 'package:audit_trail_ui/widgets/event_details_sheet.dart';
import 'package:audit_trail_ui/widgets/event_list_tile.dart';
import 'package:audit_trail_ui/widgets/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (mounted) context.read<AuditProvider>().refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: buildAppBar(),
      body: Consumer<AuditProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading && provider.events.isEmpty) {
            return const Center(
              child: CircularProgressIndicator(color: AppTheme.info),
            );
          }

          if (provider.error != null && provider.events.isEmpty) {
            return buildErrorState(provider);
          }

          return RefreshIndicator(
            onRefresh: provider.refresh,
            color: AppTheme.info,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _buildStatsSection(provider)),

                SliverToBoxAdapter(child: _buildfilterBar(provider)),

                SliverToBoxAdapter(child: _buildColumnHeaders()),

                provider.events.isEmpty
                    ? SliverToBoxAdapter(child: buildEmptyState())
                    : SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => EventListTile(
                            event: provider.events[index],
                            onTap: () => EventDetailsSheet.show(
                              context,
                              provider.events[index],
                            ),
                          ),
                          childCount: provider.events.length,
                        ),
                      ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildEmptyState() {
    return const Padding(
      padding: EdgeInsets.all(60),
      child: Center(
        child: Text(
          'No events found',
          style: TextStyle(color: AppTheme.textMuted),
        ),
      ),
    );
  }

  PreferredSizeWidget buildAppBar() {
    return AppBar(
      backgroundColor: AppTheme.surface,
      elevation: 0,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppTheme.border),
      ),

      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppTheme.info.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.bolt, color: AppTheme.info, size: 18),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Audit Trail',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Kafka · MongoDB · Redis ',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 10),
              ),
            ],
          ),
        ],
      ),

      actions: [
        Consumer<AuditProvider>(
          builder: (context, provider, _) => IconButton(
            icon: provider.isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppTheme.info,
                    ),
                  )
                : const Icon(Icons.refresh, color: AppTheme.textSecondary),
            onPressed: provider.isLoading ? null : provider.refresh,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsSection(AuditProvider provider) {
    final stats = provider.stats;

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                StatCard(
                  label: 'Total Events',
                  value: '${stats?.totalEvents ?? 0}',
                ),
                const SizedBox(width: 12),

                StatCard(
                  label: 'Success',
                  value: '${stats?.byOutcome['SUCCESS'] ?? 0}',
                  accentColor: AppTheme.success,
                ),
                const SizedBox(width: 12),
                StatCard(
                  label: 'Failures',
                  value: '${stats?.byOutcome['FAILURE'] ?? 0}',
                  accentColor: AppTheme.failure,
                ),
                const SizedBox(width: 12),
                StatCard(
                  label: 'Last 24h',
                  value: '${stats?.last24Hours ?? 0}',
                  accentColor: AppTheme.info,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildfilterBar(AuditProvider provider) {
    final services = [
      null,
      'payment-service',
      'auth-service',
      'order-service',
      'inventory-service',
      'notification-service',
    ];

    final outcomes = [null, 'SUCCESS', 'FAILURES', 'WARNING', 'INFO'];

    return Container(
      padding: const EdgeInsetsGeometry.fromLTRB(16, 0, 16, 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _FilterChipRow(
              label: 'Service',
              options: services,
              selected: provider.selectedService,
              onSelected: provider.setServiceFilter,
              getLabel: (s) => s ?? 'All',
              getColor: (s) => s != null
                  ? AppTheme.getServiceColor(s)
                  : AppTheme.textSecondary,
            ),
            const SizedBox(width: 16),

            _FilterChipRow(
              label: 'Outcome',
              options: outcomes,
              selected: provider.selectedOutcome,
              onSelected: provider.setOutcomeFilter,
              getLabel: (s) => s ?? 'All',
              getColor: (s) => s != null
                  ? AppTheme.getOutcomeColor(s)
                  : AppTheme.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildColumnHeaders() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(
          top: BorderSide(color: AppTheme.border),
          bottom: BorderSide(color: AppTheme.border),
        ),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: _headerText('Service')),
          Expanded(flex: 3, child: _headerText('Event Type')),
          Expanded(flex: 3, child: _headerText('Actor')),
          Expanded(flex: 3, child: _headerText('Time')),
          _headerText('Outcome'),
        ],
      ),
    );
  }

  Widget _headerText(String text) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        color: AppTheme.textSecondary,
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 1,
      ),
    );
  }

  Widget buildErrorState(AuditProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, color: AppTheme.textMuted, size: 48),
            const SizedBox(height: 16),
            const Text(
              'Could not reach the server',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              provider.error ?? '',
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: provider.refresh,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.info,
                side: const BorderSide(color: AppTheme.info),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipRow extends StatelessWidget {
  final String label;
  final List<String?> options;
  final String? selected;
  final ValueChanged<String?> onSelected;
  final String Function(String?) getLabel;
  final Color Function(String?) getColor;

  const _FilterChipRow({
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelected,
    required this.getLabel,
    required this.getColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: options.map((option) {
        final isSelected = option == selected;
        final color = getColor(option);

        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () => onSelected(option),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: isSelected
                    ? color.withValues(alpha: 0.15)
                    : AppTheme.surface,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: isSelected ? color : AppTheme.border),
              ),
              child: Text(
                getLabel(option),
                style: TextStyle(
                  color: isSelected ? color : AppTheme.textSecondary,
                  fontSize: 11,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
