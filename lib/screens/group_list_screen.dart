import 'package:flutter/material.dart';

import '../models/study_group.dart';
import 'group_detail_screen.dart';
import '../widgets/spots_badge.dart';

/// TODO(Suhaib): replace this placeholder with the real Group List screen
/// (GroupCard, search, "Open spots only" chip, sort menu).
class GroupListScreen extends StatelessWidget {
  final List<StudyGroup> groups;
  final void Function(List<StudyGroup>) onGroupsChanged;

  const GroupListScreen({
    super.key,
    required this.groups,
    required this.onGroupsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crammer')),
      body: ListView(
        children: [
          for (final g in groups)
            ListTile(
              title: Text('${g.name} • ${g.courseCode}'),
              subtitle: Text('${g.memberCount}/${g.maxMembers} members'),
              trailing: SpotsBadge(group: g),
              //Harith: opens Group Detail. Keep this onTap when replacing with GroupCard.
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => GroupDetailScreen(
                    group: g,
                    groups: groups,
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
