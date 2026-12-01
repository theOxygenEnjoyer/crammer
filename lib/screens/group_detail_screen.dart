import 'package:flutter/material.dart';
import 'package:crammer/models/study_group.dart';
import 'package:crammer/screens/add_edit_group_screen.dart';

class GroupDetailScreen extends StatelessWidget {
  const GroupDetailScreen({super.key, required this.group});

  final StudyGroup group;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Group details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit group',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddEditGroupScreen(group: group),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: 'Delete group',
            onPressed: () {}, // shortcut: does nothing yet, wire up in milestone 2
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(group.name,
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Card(child: ListTile(
              leading: const Icon(Icons.school),
              title: const Text('Course'),
              subtitle: Text(group.courseCode),
            )),
            Card(child: ListTile(
              leading: const Icon(Icons.place),
              title: const Text('Venue'),
              subtitle: Text(group.venue.isEmpty ? 'Not set' : group.venue),
            )),
            Card(child: ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Time'),
              subtitle: Text(
                  group.meetingTime.isEmpty ? 'Not set' : group.meetingTime),
            )),
            Card(child: ListTile(
              leading: const Icon(Icons.notes),
              title: const Text('Description'),
              subtitle: Text(
                  group.description.isEmpty ? 'Not set' : group.description),
            )),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  '${group.memberCount}/${group.maxMembers} members',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () {}, // shortcut: does nothing yet, wire up in milestone 2
              child: Text(group.isJoined ? 'Leave group' : 'Join group'),
            ),
          ],
        ),
      ),
    );
  }
}