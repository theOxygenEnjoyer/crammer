import 'package:flutter/material.dart';

import '../models/study_group.dart';
import '../widgets/group_card.dart';
import 'group_detail_screen.dart';

class ProfileScreen extends StatelessWidget {
  final List<StudyGroup> groups;
  final void Function(List<StudyGroup>) onGroupsChanged;

  const ProfileScreen({
    super.key,
    required this.groups,
    required this.onGroupsChanged,
  });

  @override
  Widget build(BuildContext context) {
    final joined = groups.where((g) => g.isJoined).toList();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── User info row ──
          Row(
            children: [
              const CircleAvatar(
                radius: 36,
                child: Icon(Icons.person, size: 36),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Student Name',
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Matric No.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ── Stats card (E3 layout — values wired in milestone 3) ──
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          '${groups.length}',
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Total Groups',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 40,
                    child: VerticalDivider(
                      color: theme.colorScheme.outlineVariant,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          '${joined.length}',
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Joined',
                          style: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // ── My groups section ──
          Text('My groups', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),

          if (joined.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.only(top: 32),
                child: Text("You haven't joined any groups yet."),
              ),
            )
          else
            for (final g in joined)
              GroupCard(
                group: g,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => GroupDetailScreen(
                      group: g,
                      groups: groups, // full list, not just joined ones
                      onGroupsChanged: onGroupsChanged,
                    ),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
