import 'package:flutter/material.dart';
import 'package:crammer/models/study_group.dart';
import 'package:crammer/screens/add_edit_group_screen.dart';

class GroupDetailScreen extends StatefulWidget {
  const GroupDetailScreen({
    super.key,
    required this.group,
    required this.groups,
    required this.onGroupsChanged,
  });

  final StudyGroup group;
  final List<StudyGroup> groups;
  final void Function(List<StudyGroup>) onGroupsChanged;

  @override
  State<GroupDetailScreen> createState() => _GroupDetailScreenState();
}

class _GroupDetailScreenState extends State<GroupDetailScreen> {
  late StudyGroup _group = widget.group;
  late List<StudyGroup> _groups = widget.groups;

  void _save(StudyGroup updated) {
    _groups = [for (final g in _groups) g.id == updated.id ? updated : g];
    widget.onGroupsChanged(_groups); // the shell saves to storage
    setState(() => _group = updated);
  }

  void _toggleJoin() {
    if (_group.isJoined) {
      _save(_group.copyWith(
          isJoined: false, memberCount: _group.memberCount - 1));
    } else if (!_group.isFull) {
      _save(_group.copyWith(
          isJoined: true, memberCount: _group.memberCount + 1));
    }
  }

  Future<void> _delete() async {
    final sure = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete group?'),
        content: Text('Delete ${_group.name}? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false), // No = false
            child: const Text('No'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true), // Yes = true
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (sure != true || !mounted) return;
    widget.onGroupsChanged(_groups.where((g) => g.id != _group.id).toList());
    Navigator.pop(context); // back to the list
  }

  @override
  Widget build(BuildContext context) {
    final group = _group;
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
            onPressed: _delete,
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
              onPressed: group.isFull && !group.isJoined ? null : _toggleJoin,
              child: Text(group.isJoined
                  ? 'Leave group'
                  : group.isFull
                      ? 'Group is full'
                      : 'Join group'),
            ),
          ],
        ),
      ),
    );
  }
}