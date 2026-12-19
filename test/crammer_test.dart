import 'package:crammer/data/dummy_data.dart';
import 'package:crammer/main.dart';
import 'package:crammer/models/study_group.dart';
import 'package:crammer/services/group_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('StudyGroup model', () {
    test('toJson/fromJson round-trips all 10 fields', () {
      final group = StudyGroup(
        id: 'g-test',
        name: 'Algorithms Prep',
        courseCode: 'CSCI 2310',
        description: 'Graphs and DP drills.',
        venue: 'Library L3',
        meetingTime: 'Mon 8 pm',
        maxMembers: 5,
        memberCount: 1,
        isJoined: true,
        createdAt: DateTime(2026, 12, 19, 10, 30),
      );

      final restored = StudyGroup.fromJson(group.toJson());

      expect(restored.id, group.id);
      expect(restored.name, group.name);
      expect(restored.courseCode, group.courseCode);
      expect(restored.description, group.description);
      expect(restored.venue, group.venue);
      expect(restored.meetingTime, group.meetingTime);
      expect(restored.maxMembers, group.maxMembers);
      expect(restored.memberCount, group.memberCount);
      expect(restored.isJoined, group.isJoined);
      expect(restored.createdAt, group.createdAt);
      expect(restored.spotsLeft, 4);
      expect(restored.isFull, isFalse);
    });

    test('isFull is true when there are no spots left', () {
      final full = dummyGroups().firstWhere((g) => g.id == 'g2');
      expect(full.spotsLeft, 0);
      expect(full.isFull, isTrue);
    });
  });

  group('GroupStorage', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('load returns null on first launch', () async {
      expect(await GroupStorage().load(), isNull);
    });

    test('saved groups are loaded by a fresh GroupStorage instance', () async {
      final groups = dummyGroups();
      await GroupStorage().save(groups);

      final loaded = await GroupStorage().load();

      expect(loaded, isNotNull);
      expect(loaded!.length, groups.length);
      expect(loaded.first.name, groups.first.name);
      expect(loaded.last.memberCount, groups.last.memberCount);
    });
  });

  group('Crammer app', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    Future<void> launchApp(WidgetTester tester) async {
      await tester.pumpWidget(const CrammerApp());
      await tester.pumpAndSettle();
    }

    Future<void> restartApp(WidgetTester tester) async {
      // Tear the widget tree down and build it again, so HomeShell reloads
      // from shared_preferences just like a real app restart.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
      await launchApp(tester);
    }

    Future<void> tapVisible(WidgetTester tester, Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    void usePhoneSize(WidgetTester tester) {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
    }

    testWidgets('join/leave updates the count and survives a restart',
        (tester) async {
      usePhoneSize(tester);
      await launchApp(tester);

      expect(find.text('4 of 4 groups'), findsOneWidget);

      // Database Revision is the newest dummy group: 2/5, not joined yet.
      await tester.tap(find.text('Database Revision • CSCI 3305'));
      await tester.pumpAndSettle();
      expect(find.text('2/5 members'), findsOneWidget);
      expect(find.text('Join group'), findsOneWidget);

      await tapVisible(tester, find.text('Join group'));
      expect(find.text('3/5 members'), findsOneWidget);
      expect(find.text('Leave group'), findsOneWidget);

      await restartApp(tester);
      await tester.tap(find.text('Database Revision • CSCI 3305'));
      await tester.pumpAndSettle();
      expect(find.text('3/5 members'), findsOneWidget);
      expect(find.text('Leave group'), findsOneWidget);

      await tapVisible(tester, find.text('Leave group'));
      expect(find.text('2/5 members'), findsOneWidget);
      expect(find.text('Join group'), findsOneWidget);

      await restartApp(tester);
      await tester.tap(find.text('Database Revision • CSCI 3305'));
      await tester.pumpAndSettle();
      expect(find.text('2/5 members'), findsOneWidget);
      expect(find.text('Join group'), findsOneWidget);
    });

    testWidgets('add form validates input, saves and survives a restart',
        (tester) async {
      usePhoneSize(tester);
      await launchApp(tester);

      await tester.tap(find.byTooltip('Add group'));
      await tester.pumpAndSettle();

      // Empty form: required-field rules fire.
      await tapVisible(tester, find.text('Save'));
      expect(find.text('Group name is required'), findsOneWidget);
      expect(find.text('Course code is required'), findsOneWidget);
      expect(find.text('Max members is required'), findsOneWidget);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Physics Pals');
      await tester.enterText(fields.at(1), 'PHYS 1010');
      await tester.enterText(fields.at(2), 'Lab 1');
      await tester.enterText(fields.at(3), 'Sat 10 am');
      await tester.enterText(fields.at(4), '1');

      // Max members must be a whole number between 2 and 10.
      await tapVisible(tester, find.text('Save'));
      expect(find.text('Must be between 2 and 10'), findsOneWidget);

      await tester.enterText(fields.at(4), '4');
      await tester.enterText(fields.at(5), 'Weekly problem solving.');
      await tapVisible(tester, find.text('Save'));

      expect(find.text('5 of 5 groups'), findsOneWidget);
      expect(find.text('Physics Pals • PHYS 1010'), findsOneWidget);

      await restartApp(tester);
      expect(find.text('5 of 5 groups'), findsOneWidget);
      expect(find.text('Physics Pals • PHYS 1010'), findsOneWidget);
    });

    testWidgets('delete asks for confirmation and survives a restart',
        (tester) async {
      usePhoneSize(tester);
      await launchApp(tester);

      await tester.tap(find.text('Database Revision • CSCI 3305'));
      await tester.pumpAndSettle();

      // Cancel keeps the group.
      await tapVisible(tester, find.byTooltip('Delete group'));
      expect(find.text('Delete group?'), findsOneWidget);
      await tapVisible(tester, find.text('Cancel'));
      expect(find.text('Database Revision'), findsOneWidget);

      // Confirm deletes it and returns to the list.
      await tapVisible(tester, find.byTooltip('Delete group'));
      await tapVisible(tester, find.text('Delete'));
      expect(find.text('3 of 3 groups'), findsOneWidget);
      expect(find.text('Database Revision • CSCI 3305'), findsNothing);

      await restartApp(tester);
      expect(find.text('3 of 3 groups'), findsOneWidget);
      expect(find.text('Database Revision • CSCI 3305'), findsNothing);
    });

    testWidgets('search, open-spots filter, sort and profile stats work',
        (tester) async {
      usePhoneSize(tester);
      await launchApp(tester);

      // Search-as-you-type.
      await tester.enterText(find.byType(TextField), 'math');
      await tester.pumpAndSettle();
      expect(find.text('1 of 4 groups'), findsOneWidget);
      expect(find.text('Calculus Crew • MATH 1310'), findsOneWidget);

      await tester.tap(find.byTooltip('Clear search'));
      await tester.pumpAndSettle();
      expect(find.text('4 of 4 groups'), findsOneWidget);

      // "Open spots only" hides the full Calculus Crew group.
      await tester.tap(find.text('Open spots only'));
      await tester.pumpAndSettle();
      expect(find.text('3 of 4 groups'), findsOneWidget);
      expect(find.text('Calculus Crew • MATH 1310'), findsNothing);
      await tester.tap(find.text('Open spots only'));
      await tester.pumpAndSettle();

      // E2 sort menu: by name, first card is Calculus Crew.
      await tester.tap(find.byTooltip('Sort'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sort by name'));
      await tester.pumpAndSettle();
      final firstName = tester.widget<Text>(
        find.textContaining('•').first,
      );
      expect(firstName.data, 'Calculus Crew • MATH 1310');

      // Profile E3 stats: 4 total, 1 joined (DS Finals Prep in dummy data).
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Total Groups'), findsOneWidget);
      expect(find.text('Joined'), findsOneWidget);
      expect(find.text('4'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('My groups'), findsOneWidget);
      expect(find.text('DS Finals Prep • CSCI 2301'), findsOneWidget);
    });

    testWidgets('editing a group updates the list and survives a restart',
        (tester) async {
      usePhoneSize(tester);
      await launchApp(tester);

      await tester.tap(find.text('Database Revision • CSCI 3305'));
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byTooltip('Edit group'));

      final nameField = find.byType(TextFormField).at(0);
      await tester.enterText(nameField, 'Database Finals Drill');
      await tapVisible(tester, find.text('Save'));

      expect(find.text('Database Finals Drill'), findsOneWidget);
      expect(find.text('2/5 members'), findsOneWidget);

      await restartApp(tester);
      expect(find.text('Database Finals Drill • CSCI 3305'), findsOneWidget);
      expect(find.text('Database Revision • CSCI 3305'), findsNothing);
    });
  });
}
