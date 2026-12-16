import 'package:flutter/material.dart';

import '../models/study_group.dart';

class AddEditGroupScreen extends StatefulWidget {
  final StudyGroup? group;

  const AddEditGroupScreen({super.key, this.group});

  bool get isEditing => group != null;

  @override
  State<AddEditGroupScreen> createState() => _AddEditGroupScreenState();
}

class _AddEditGroupScreenState extends State<AddEditGroupScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameCtrl;
  late final TextEditingController _courseCodeCtrl;
  late final TextEditingController _venueCtrl;
  late final TextEditingController _timeCtrl;
  late final TextEditingController _maxMembersCtrl;
  late final TextEditingController _descriptionCtrl;

  @override
  void initState() {
    super.initState();
    final g = widget.group;
    _nameCtrl = TextEditingController(text: g?.name ?? '');
    _courseCodeCtrl = TextEditingController(text: g?.courseCode ?? '');
    _venueCtrl = TextEditingController(text: g?.venue ?? '');
    _timeCtrl = TextEditingController(text: g?.meetingTime ?? '');
    _maxMembersCtrl =
        TextEditingController(text: g != null ? '${g.maxMembers}' : '');
    _descriptionCtrl = TextEditingController(text: g?.description ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _courseCodeCtrl.dispose();
    _venueCtrl.dispose();
    _timeCtrl.dispose();
    _maxMembersCtrl.dispose();
    _descriptionCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final group = StudyGroup(
      id: widget.group?.id ?? now.millisecondsSinceEpoch.toString(),
      name: _nameCtrl.text.trim(),
      courseCode: _courseCodeCtrl.text.trim(),
      description: _descriptionCtrl.text.trim(),
      venue: _venueCtrl.text.trim(),
      meetingTime: _timeCtrl.text.trim(),
      maxMembers: int.parse(_maxMembersCtrl.text.trim()),
      memberCount: widget.group?.memberCount ?? 0,
      isJoined: widget.group?.isJoined ?? false,
      createdAt: widget.group?.createdAt ?? now,
    );

    Navigator.pop(context, group);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit group' : 'New group'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Group name *',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Group name is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _courseCodeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Course code *',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Course code is required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _venueCtrl,
                decoration: const InputDecoration(
                  labelText: 'Venue',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _timeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Time',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _maxMembersCtrl,
                decoration: const InputDecoration(
                  labelText: 'Max members (2–10) *',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Max members is required';
                  final n = int.tryParse(v.trim());
                  if (n == null) return 'Enter a whole number';
                  if (n < 2 || n > 10) return 'Must be between 2 and 10';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descriptionCtrl,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: 4,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _save,
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
