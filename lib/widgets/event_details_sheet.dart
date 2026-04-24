import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../models/audit_event.dart';
import '../theme/app_theme.dart';
import 'outcome_badge.dart';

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
        return Column(children: [
         Container(margin: const EdgeInsets.only(top: 12 , bottom: 8),)
        ],
        );
      },
    );
  }
}
