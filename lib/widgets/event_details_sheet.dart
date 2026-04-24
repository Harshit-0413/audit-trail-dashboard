import 'package:audit_trail_ui/widgets/outcome_badge.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/audit_event.dart';
import '../theme/app_theme.dart';

class EventDetailsSheet extends StatelessWidget {
  final AuditEvent event;

  const EventDetailsSheet({super.key, required this.event});

  static void show(BuildContext context, AuditEvent event) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => EventDetailsSheet(event: event),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 12, bottom: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppTheme.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  const Text(
                    'Event Detail',
                    style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  OutcomeBadge(outcome: event.outcome),
                ],
              ),
            ),
            const Divider(color: AppTheme.border, height: 1),

            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                children: [
                  _DetailRow(label: 'Event ID', value: event.id),
                  _DetailRow(label: 'Service', value: event.serviceName),
                  _DetailRow(label: 'Event Type', value: event.eventType),
                  _DetailRow(label: 'Actor', value: event.actorId ?? '-'),
                  _DetailRow(label: 'Resource', value: event.resourceId ?? '-'),
                  _DetailRow(
                    label: 'Correlation ID',
                    value: event.correlationId,
                  ),
                  _DetailRow(
                    label: 'IP Address',
                    value: event.ipAddress ?? '-',
                  ),
                  _DetailRow(
                    label: 'Timestamp',
                    value: DateFormat(
                      'dd MM yyyy , HH:mm:ss',
                    ).format(event.timestamp),
                  ),

                  if (event.metadata.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Text(
                      'METADATA',
                      style: GoogleFonts.inter(
                        color: AppTheme.textSecondary,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _MetadataBlock(metadata: event.metadata),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: GoogleFonts.inter(
              color: AppTheme.textSecondary,
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              color: AppTheme.textPrimary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetadataBlock extends StatelessWidget {
  final Map<String, dynamic> metadata;

  const _MetadataBlock({required this.metadata});

  @override
  Widget build(BuildContext context) {
    final formatted = metadata.entries
        .map((e) => ' "${e.key}": "${e.value}"')
        .join(',\n');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '{',
                style: GoogleFonts.jetBrainsMono(
                  color: AppTheme.success,
                  fontSize: 12,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Clipboard.setData(ClipboardData(text: metadata.toString()));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Copied to clipboard')),
                  );
                },
                child: Text(
                  'copy',
                  style: GoogleFonts.inter(
                    color: AppTheme.textMuted,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          Text(
            formatted,
            style: GoogleFonts.jetBrainsMono(
              color: AppTheme.textSecondary,
              fontSize: 11,
              height: 1.6,
            ),
          ),
          Text(
            '}',
            style: GoogleFonts.jetBrainsMono(
              color: AppTheme.success,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
