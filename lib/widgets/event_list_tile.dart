import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/audit_event.dart';
import '../theme/app_theme.dart';
import 'outcome_badge.dart';

class EventListTile extends StatelessWidget {
  final AuditEvent event;
  final VoidCallback onTap;

  const EventListTile({super.key, required this.event, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppTheme.border)),
        ),
        child: Row(
          children: [
            Expanded(flex: 3, child: _ServiceTag(name: event.serviceName)),

            Expanded(
              flex: 4,
              child: Text(
                event.eventType,
                style: GoogleFonts.jetBrainsMono(
                  color: AppTheme.textPrimary,
                  fontSize: 12,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                event.actorId ?? '-',
                style: GoogleFonts.jetBrainsMono(
                  color: AppTheme.textSecondary,
                  fontSize: 11,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(
              width: 60,
              child: Text(
                DateFormat('HH:mm:ss').format(event.timestamp),
                style: GoogleFonts.inter(
                  color: AppTheme.textMuted,
                  fontSize: 11,
                ),
              ),
            ),
            OutcomeBadge(outcome: event.outcome),
          ],
        ),
      ),
    );
  }
}

class _ServiceTag extends StatelessWidget {
  final String name;

  const _ServiceTag({required this.name});

  @override
  Widget build(BuildContext context) {
    final color = AppTheme.getServiceColor(name);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Text(
        name,
        style: GoogleFonts.jetBrainsMono(color: color, fontSize: 10),
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}
