# Crammer

CSCI 4311 Mobile Application Development, Section 1 (Topic 9: Study Groups).

Crammer is a Flutter app that lists study groups looking for members. Students can join or leave a group, see the member count update, and create, edit or delete their own groups. Data is saved with `shared_preferences`, so it survives an app restart.

## Run steps

1. Install Flutter (stable) and run `flutter doctor`.
2. Clone the repo and open the folder:
   ```
   git clone <repo-url>
   cd crammer
   ```
3. Get dependencies: `flutter pub get`
4. Run on an emulator or device: `flutter run`

## Project structure

```
lib/
  main.dart                 App entry
  models/study_group.dart   StudyGroup model (toJson / fromJson)
  services/group_storage.dart  shared_preferences save/load
  data/dummy_data.dart      Starter groups for first launch
  screens/
    home_shell.dart         Bottom nav + owns the group list
    group_list_screen.dart  Groups tab
    group_detail_screen.dart Group Detail
    group_form_screen.dart  Add/Edit form
    profile_screen.dart     Profile tab
  widgets/group_card.dart   Reusable GroupCard
```

## How the data flows

`HomeShell` loads the groups in `initState` (dummy data on first launch) and holds the list. Every screen receives `groups` and an `onGroupsChanged(newList)` callback. Call it after any add/edit/delete/join/leave and the shell updates the UI and saves to storage.

## Feature checklist

- [ ] Group List with GroupCard
- [ ] Search-as-you-type + "Open spots only" chip
- [ ] E2 Sort menu (name / newest)
- [ ] Group Detail
- [ ] Join / Leave + member count
- [ ] Delete with confirm dialog
- [ ] E8 "Full" / "x spots left" badge
- [ ] Add / Edit form with validation
- [ ] Profile with "My groups"
- [ ] E3 Stats card
- [x] StudyGroup model with toJson/fromJson
- [x] GroupStorage (shared_preferences)
- [x] Bottom-nav shell + dummy data
- [ ] Data survives restart (tested)

## Contribution

| Member | Matric no. | Contribution |
|---|---|---|
| Muhammad Imran bin Nor Azuhar (Leader) | 2318281 | Add/Edit form, validation, Profile, E3 stats card |
| Muhammad Amirul Haziq bin Muhamad Hasmahadi | 2319959 | Model, GroupStorage, bottom-nav shell, dummy data, README |
| Muhammad Harith Ikhwan bin Mohamed Hanef | 2310515 | Group Detail, Join/Leave, delete dialog, E8 badge |
| Suhaib Adnaan | 2317573 | Group List, GroupCard, search + filter, E2 sort |
