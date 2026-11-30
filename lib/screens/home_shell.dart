import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/study_group.dart';
import '../services/group_storage.dart';
import 'group_list_screen.dart';
import 'profile_screen.dart';

/// Bottom-navigation shell. It owns the list of groups, loads it on start
/// and saves it after every change. Screens get the list and call
/// [onGroupsChanged] with the new list whenever they add/edit/delete/join.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final GroupStorage _storage = GroupStorage();
  List<StudyGroup> _groups = [];
  int _index = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final stored = await _storage.load();
    if (!mounted) return;
    final groups = stored ?? dummyGroups();
    setState(() {
      _groups = groups;
      _loading = false;
    });
    // Persist the starter data once so storage is initialised from the
    // very first launch instead of waiting for the first edit.
    if (stored == null) {
      await _persist(groups);
    }
  }

  void _onGroupsChanged(List<StudyGroup> updated) {
    setState(() => _groups = updated);
    _persist(updated);
  }

  Future<void> _persist(List<StudyGroup> groups) async {
    try {
      await _storage.save(groups);
    } catch (error, stackTrace) {
      debugPrint('Could not save study groups: $error\n$stackTrace');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final pages = <Widget>[
      GroupListScreen(groups: _groups, onGroupsChanged: _onGroupsChanged),
      ProfileScreen(groups: _groups, onGroupsChanged: _onGroupsChanged),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.list), label: 'Groups'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
