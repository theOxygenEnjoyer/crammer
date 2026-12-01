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
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _courseCodeCtrl,
                decoration: const InputDecoration(
                  labelText: 'Course code *',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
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
                onPressed: () {}, // TODO(Imran): wire up save + validation in milestone 2
                child: const Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
