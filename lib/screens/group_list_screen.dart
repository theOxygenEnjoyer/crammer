import 'package:flutter/material.dart';

import '../models/study_group.dart';
import '../widgets/group_card.dart';
import 'add_edit_group_screen.dart';
import 'group_detail_screen.dart';

enum SortOption { name, newest }

class GroupListScreen extends StatefulWidget {
  final List<StudyGroup> groups;
  final void Function(List<StudyGroup>) onGroupsChanged;

  const GroupListScreen({
    super.key,
    required this.groups,
    required this.onGroupsChanged,
  });

  @override
  State<GroupListScreen> createState() => _GroupListScreenState();
}

class _GroupListScreenState extends State<GroupListScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';
  bool _openOnly = false;
  SortOption _sort = SortOption.newest;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<StudyGroup> get _visibleGroups {
    final q = _query.trim().toLowerCase();

    final result = widget.groups.where((g) {
      final matchesSearch = q.isEmpty ||
          g.name.toLowerCase().contains(q) ||
          g.courseCode.toLowerCase().contains(q);
      final matchesFilter = !_openOnly || !g.isFull;
      return matchesSearch && matchesFilter;
    }).toList();

    if (_sort == SortOption.name) {
      result.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    } else {
      result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }
    return result;
  }

  void _openDetail(StudyGroup g) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GroupDetailScreen(
          group: g,
          groups: widget.groups,
          onGroupsChanged: widget.onGroupsChanged,
        ),
      ),
    );
  }

  Future<void> _addGroup() async {
    final created = await Navigator.push<StudyGroup>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditGroupScreen()),
    );
    if (created != null) {
      widget.onGroupsChanged([...widget.groups, created]);
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visibleGroups;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Crammer'),
        actions: [
          PopupMenuButton<SortOption>(
            icon: const Icon(Icons.sort),
            tooltip: 'Sort',
            initialValue: _sort,
            onSelected: (value) => setState(() => _sort = value),
            itemBuilder: (_) => const [
              PopupMenuItem(value: SortOption.name, child: Text('Sort by name')),
              PopupMenuItem(
                  value: SortOption.newest, child: Text('Sort by newest')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: 'Search name or course code',
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.clear),
                        tooltip: 'Clear search',
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _query = '');
                        },
                      ),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('Open spots only'),
                  selected: _openOnly,
                  onSelected: (value) => setState(() => _openOnly = value),
                ),
                const Spacer(),
                Text(
                  '${visible.length} of ${widget.groups.length} groups',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? const Center(child: Text('No groups match your search.'))
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
                    itemCount: visible.length,
                    itemBuilder: (_, i) => GroupCard(
                      group: visible[i],
                      onTap: () => _openDetail(visible[i]),
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addGroup,
        tooltip: 'Add group',
        child: const Icon(Icons.add),
      ),
    );
  }
}
