import 'package:flutter/material.dart';

import '../models/study_group.dart';

/// TODO(Imran): replace this placeholder with the real Profile screen
/// (stats card E3, "My groups" list using GroupCard).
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
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        children: [
          ListTile(title: Text('Total groups: ${groups.length}')),
          ListTile(title: Text('Joined: ${joined.length}')),
          for (final g in joined)
            ListTile(title: Text('${g.name} • ${g.courseCode}')),
        ],
      ),
    );
  }
}
