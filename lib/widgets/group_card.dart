import 'package:flutter/material.dart';

import '../models/study_group.dart';
import 'spots_badge.dart';

// Card showing one study group. Used on the Group List and Profile screens.
// Layout (from the hand sketch):
//   Name • Course code
//   Venue • Time [if filled in]
//   x / y members [spots-left badge]

class GroupCard extends StatelessWidget {
  final StudyGroup group;
  final VoidCallback? onTap;

  const GroupCard({super.key, required this.group, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Only show the venue/time parts that were filled in.
    final whereWhen = [group.venue, group.meetingTime]
        .where((s) => s.isNotEmpty)
        .join(' • ');

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${group.name} • ${group.courseCode}',
                style: theme.textTheme.titleMedium,
              ),
              if (whereWhen.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  whereWhen,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.people_outline, size: 18),
                  const SizedBox(width: 6),
                  Text('${group.memberCount} / ${group.maxMembers} members'),
                  const Spacer(),
                  SpotsBadge(group: group),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
