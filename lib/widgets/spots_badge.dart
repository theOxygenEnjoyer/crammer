import 'package:flutter/material.dart';
import 'package:crammer/models/study_group.dart';

class SpotsBadge extends StatelessWidget {
  const SpotsBadge({super.key, required this.group});

  final StudyGroup group;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final left = group.spotsLeft;
    return Chip(
      label: Text(group.isFull
          ? 'Full'
          : left == 1
              ? '1 spot left'
              : '$left spots left'),
      backgroundColor:
          group.isFull ? colors.errorContainer : colors.primaryContainer,
    );
  }
}