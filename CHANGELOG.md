# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [bc135eb] - 2026-12-24 21:33:16 IST

- **Progression**: `b2193e9` --> `7199238` --> `bc135eb`
- **Old Commit Hash**: `b2193e9` (changelog commit: `7199238`)
- **New Commit Hash**: `bc135eb`
- **Timestamp (IST)**: `2026-12-24 21:33:16 IST`
- **Commit Message**: `Complete application testing and fixes`

### Progression Summary
Performed complete application verification across all screens, 5-tab navigation, search, bookmarks, interactive quiz, progress tracking, checklists, local storage, light/dark themes, notifications, and responsive layouts.
Fixed a potential horizontal overflow in `QuizScreen` (`Source-Code/lib/screens/quiz_screen.dart`) by wrapping the answer-feedback header text (`Correct` / `Not quite — here is why:`) in `Expanded`.
Added `Source-Code/test/quiz_screen_test.dart` covering the end-to-end interactive quiz UI flow (category filter, answer feedback, explanations, score summary, and persisted stats); verified with `flutter analyze` (0 issues) and `flutter test` (48/48 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__20-01-30.log` (4,425 bytes) is the latest non-empty session log; `2026-12-24__21-02-59.log` (0 bytes) is the current active hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested full application testing and fixes.

---

## [b2193e9] - 2026-12-24 21:26:35 IST

- **Progression**: `6ce4398` --> `6793bb0` --> `b2193e9`
- **Old Commit Hash**: `6ce4398` (changelog commit: `6793bb0`)
- **New Commit Hash**: `b2193e9`
- **Timestamp (IST)**: `2026-12-24 21:26:35 IST`
- **Commit Message**: `Improve responsive design`

### Progression Summary
Added `ResponsiveBreakpoints` (`navigationRail = 840`, `maxContentWidth = 820`) and `ResponsiveContent` (`Source-Code/lib/widgets/responsive_container.dart`), and updated `HomeShell` to switch between bottom `NavigationBar` (`< 840dp`) and scrollable `NavigationRail` (`>= 840dp`) with `SafeArea`, ellipsized app bar titles, and scrollable about dialog content.
Fixed overflow, alignment, and text-scaling issues across `TopicCard` (`Expanded` + `Wrap` header with `Semantics(label: 'Completed lesson')`), `HomeScreen` (text-scaled carousel height and ellipsized headers), `SavedScreen` (adaptive `SegmentedButton`, stacked checklist stage chips, ellipsized count text), and `ProfileScreen` (scrollable edit profile dialog).
Added `Source-Code/test/responsive_layout_test.dart` covering `320x640`, `1024x768`, `900x400`, and `360x800` at `1.4x` text scale; verified with `flutter analyze` (0 issues) and `flutter test` (47/47 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__20-01-30.log` (4,425 bytes) is the latest non-empty session log; `2026-12-24__21-02-59.log` (0 bytes) is the current active hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested responsive layout improvements and tests.

---

## [6ce4398] - 2026-12-24 21:17:35 IST

- **Progression**: `0c3af62` --> `6ecd0a7` --> `6ce4398`
- **Old Commit Hash**: `0c3af62` (changelog commit: `6ecd0a7`)
- **New Commit Hash**: `6ce4398`
- **Timestamp (IST)**: `2026-12-24 21:17:35 IST`
- **Commit Message**: `Add learning notifications`

### Progression Summary
Added Android `POST_NOTIFICATIONS` permission (`AndroidManifest.xml`) and a native notification channel/permission handler (`MainActivity.kt` on `com.rentora.rentora/notifications`).
Added `NotificationService` (`Source-Code/lib/services/notification_service.dart`), persisted notification preferences in `LocalStorageService` and `AppState`, and added the **Learning Reminders** card (enable toggle, frequency selector, reminder time picker, and **Send Test Reminder**) to `ProfileScreen`.
Verified with `flutter analyze` (0 issues), `flutter test` (43/43 passing including `notifications_test.dart`), and `flutter build apk --release` (`app-release.apk`, 49.3 MB). No physical Android device/emulator was attached via `adb devices`.

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__20-01-30.log` (4,425 bytes) is the latest non-empty session log; `2026-12-24__21-02-59.log` (0 bytes) is the current active hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested learning reminder notifications and tests.

---

## [0c3af62] - 2026-12-24 21:07:21 IST

- **Progression**: `bc30226` --> `f5bb726` --> `0c3af62`
- **Old Commit Hash**: `bc30226` (changelog commit: `f5bb726`)
- **New Commit Hash**: `0c3af62`
- **Timestamp (IST)**: `2026-12-24 21:07:21 IST`
- **Commit Message**: `Add dark mode`

### Progression Summary
Added a Material 3 `Light` / `Dark` / `System` `SegmentedButton<ThemeMode>` selector to `ProfileScreen` (`Source-Code/lib/screens/profile_screen.dart`), persisted locally via `AppState.setThemeMode()` and `LocalStorageService`.
Kept the quick light/dark toggle button in the `HomeShell` app bar so users can switch themes from any tab.
Added dedicated theme tests (`Source-Code/test/theme_test.dart`) verifying both themes, switching controls, and persistence across app restart (`flutter analyze` 0 issues, `flutter test` 40/40 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__20-01-30.log` (4,425 bytes) is the latest non-empty session log; `2026-12-24__21-02-59.log` (0 bytes) is the current active hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested light/dark theme selector and tests.

---

## [bc30226] - 2026-12-24 21:04:25 IST

- **Progression**: `5349cc0` --> `d025b67` --> `bc30226`
- **Old Commit Hash**: `5349cc0` (changelog commit: `d025b67`)
- **New Commit Hash**: `bc30226`
- **Timestamp (IST)**: `2026-12-24 21:04:25 IST`
- **Commit Message**: `add local storage`

### Progression Summary
Added `LocalStorageService` and `LocalStorageData` (`Source-Code/lib/services/local_storage_service.dart`) encapsulating `SharedPreferences` persistence for bookmarks, quiz scores, completed lessons, checklist progress, user preferences, and schema versioning (`rentora_storage_version`).
Refactored `AppState` (`Source-Code/lib/state/app_state.dart`) to delegate all reads, writes, and resets through `LocalStorageService` while adding `setThemeMode()` and preserving backwards compatibility.
Added restart-persistence unit and widget tests (`Source-Code/test/local_storage_test.dart`) verifying all saved data and preferences survive a full app unmount and reload (`flutter analyze` 0 issues, `flutter test` 38/38 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__20-01-30.log` (4,425 bytes) is the latest non-empty session log; `2026-12-24__21-02-59.log` (0 bytes) is the current active hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested local storage service and restart-persistence tests.

---

## [5349cc0] - 2026-12-24 20:38:58 IST

- **Progression**: `9b99aa9` --> `8c97a4c` --> `5349cc0`
- **Old Commit Hash**: `9b99aa9` (changelog commit: `8c97a4c`)
- **New Commit Hash**: `5349cc0`
- **Timestamp (IST)**: `2026-12-24 20:38:58 IST`
- **Commit Message**: `add user profile`

### Progression Summary
Added persisted offline user profile fields (`userName`, `userEmail`, `updateUserProfile`) to `AppState` (`Source-Code/lib/state/app_state.dart`).
Enhanced `ProfileScreen` (`Source-Code/lib/screens/profile_screen.dart`) with editable user details via `_EditProfileDialog`, a **Quiz Scores** summary card (`Best Score`, `Last Score`, `Attempts`), a **Saved Bookmarks** preview list with direct navigation, and the `LearningProgressCard`.
Added unit and widget tests verifying profile persistence, editing, quiz scores, bookmarks, and learning progress (`flutter analyze` 0 issues, `flutter test` 35/35 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__19-53-58.log` (391 bytes) is the latest non-empty session log; `2026-12-24__20-01-30.log` (0 bytes) is the current active log file.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested user profile screen and its tests.

---

## [9b99aa9] - 2026-12-24 20:30:24 IST

- **Progression**: `8ce5f51` --> `ded928b` --> `9b99aa9`
- **Old Commit Hash**: `8ce5f51` (changelog commit: `ded928b`)
- **New Commit Hash**: `9b99aa9`
- **Timestamp (IST)**: `2026-12-24 20:30:24 IST`
- **Commit Message**: `add rental checklists`

### Progression Summary
Added `kMovingOutChecklist` (6 items) alongside `kMoveInChecklist` (8 items) in `Source-Code/lib/data/rentora_data.dart`.
Added `rentalChecklistCompletedCount`, `movingOutChecklistCompletedCount`, `totalChecklistCount`, `checklistProgressRatio`, and `clearChecklist()` to `AppState` (`Source-Code/lib/state/app_state.dart`).
Updated `SavedScreen` with separate interactive **Rental Checklist** and **Moving-Out Checklist** sections, progress bar, saved checkbox states, and a **Reset** action, updated `ProfileScreen` checklist total (`X/14`), and verified with `flutter analyze` (0 issues) and `flutter test` (33/33 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__19-53-58.log` (391 bytes) is the latest non-empty session log; `2026-12-24__20-01-30.log` (0 bytes) is the current active log file.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested interactive rental and moving-out checklists and their tests.

---

## [8ce5f51] - 2026-12-24 20:10:34 IST

- **Progression**: `46c8be8` --> `7908636` --> `8ce5f51`
- **Old Commit Hash**: `46c8be8` (changelog commit: `7908636`)
- **New Commit Hash**: `8ce5f51`
- **Timestamp (IST)**: `2026-12-24 20:10:34 IST`
- **Commit Message**: `add learning progress tracker`

### Progression Summary
Added `progressPercentage`, `completedCountForCategory`, and `totalCountForCategory` helpers to `AppState` (`Source-Code/lib/state/app_state.dart`).
Created reusable `LearningProgressCard` (`Source-Code/lib/widgets/learning_progress_card.dart`) displaying completed lessons count, overall learning percentage badge, progress bar, and optional per-category chips.
Integrated progress tracking across `HomeScreen`, `TopicsScreen`, and `ProfileScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (31/31 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__19-53-58.log` (391 bytes) is the latest non-empty session log; `2026-12-24__20-01-30.log` (0 bytes) is the current active log file.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested learning progress tracker and its tests.

---

## [46c8be8] - 2026-12-24 20:04:13 IST

- **Progression**: `bcf47d4` --> `b5642a3` --> `46c8be8`
- **Old Commit Hash**: `bcf47d4` (changelog commit: `b5642a3`)
- **New Commit Hash**: `46c8be8`
- **Timestamp (IST)**: `2026-12-24 20:04:13 IST`
- **Commit Message**: `add interactive quiz`

### Progression Summary
Expanded `kRentoraQuizQuestions` in `Source-Code/lib/data/rentora_data.dart` from 10 to 30 scenario-based multiple-choice questions (6 per category across all 5 legal categories, 4 options and plain-English explanation each).
Enhanced `QuizScreen` (`Source-Code/lib/screens/quiz_screen.dart`) with status icons on the instant answer-feedback banner and **Correct** / **Incorrect** summary cards on the final score screen.
Updated `rentora_data_test.dart` and `widget_test.dart` to enforce >=30 MCQs, balanced category counts, feedback display, and final score reporting (`flutter analyze` 0 issues, `flutter test` 29/29 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__19-53-58.log` (391 bytes) is the latest non-empty session log; `2026-12-24__20-01-30.log` (0 bytes) is the current active log file.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested 30-question interactive quiz and its tests.

---

## [bcf47d4] - 2026-12-24 19:59:52 IST

- **Progression**: `6221e9d` --> `72b4361` --> `bcf47d4`
- **Old Commit Hash**: `6221e9d` (changelog commit: `72b4361`)
- **New Commit Hash**: `bcf47d4`
- **Timestamp (IST)**: `2026-12-24 19:59:52 IST`
- **Commit Message**: `add bookmarks functionality`

### Progression Summary
Extended `AppState` (`Source-Code/lib/state/app_state.dart`) with persisted learning module bookmarks (`toggleModuleBookmark`, `isModuleBookmarked`, `bookmarkedModules`, `totalBookmarksCount`, `clearAllBookmarks`).
Updated `SavedScreen` to display and remove both saved core legal topics and saved learning modules with snackbar feedback and a **Clear all** action.
Added bookmark toggles to module search result cards in `HomeScreen` and `TopicsScreen`, updated `ProfileScreen` bookmark count, and verified with `flutter analyze` (0 issues) and `flutter test` (29/29 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__15-00-00.log` (5,498 bytes) is the latest non-empty session log; `2026-12-24__19-53-58.log` (0 bytes) is the current active log file.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested bookmarks functionality and its tests.

---

## [6221e9d] - 2026-12-24 15:46:41 IST

- **Progression**: `11e5843` --> `67fff08` --> `6221e9d`
- **Old Commit Hash**: `11e5843` (changelog commit: `67fff08`)
- **New Commit Hash**: `6221e9d`
- **Timestamp (IST)**: `2026-12-24 15:46:41 IST`
- **Commit Message**: `add search functionality`

### Progression Summary
Added `topic_search.dart` (`LearningModuleEntry`, `TopicSearchResults`, `kSearchableModules`, `searchAllLegalAwareness`) indexing all core `LegalTopic` guides and all 9 dedicated learning modules.
Updated `HomeScreen` and `TopicsScreen` with unified live search displaying matching module cards and topic cards that open their respective screens.
Added unit and widget tests verifying cross-topic search and opening matched modules/topics (`flutter analyze` 0 issues, `flutter test` 27/27 passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (2,336 bytes) remains the latest non-empty session log; `2026-12-24__15-00-00.log` (0 bytes) is the current hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested search functionality and its tests.

---

## [11e5843] - 2026-12-24 15:40:55 IST

- **Progression**: `0d3a454` --> `5cf5998` --> `11e5843`
- **Old Commit Hash**: `0d3a454` (changelog commit: `5cf5998`)
- **New Commit Hash**: `11e5843`
- **Timestamp (IST)**: `2026-12-24 15:40:55 IST`
- **Commit Message**: `add legal references`

### Progression Summary
Added `legal_references_data.dart` (`OfficialLegalReference`, `kLegalReferencesNote`, `kOfficialLegalReferences`) with verified official government sources (`https://mohua.gov.in`, `https://www.indiacode.nic.in`, `https://www.hud.gov`, and `https://www.gov.uk/private-renting`).
Created `LegalReferencesScreen` (`Source-Code/lib/screens/legal_references_screen.dart`) showing source names, jurisdictions, verified scope, selectable URLs, and copy-link actions.
Wired `Legal References` into `HomeScreen`, `TopicsScreen`, and `ProfileScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (25/25 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (2,336 bytes) remains the latest non-empty session log; `2026-12-24__15-00-00.log` (0 bytes) is the current hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested official government legal references module and its tests.

---

## [0d3a454] - 2026-12-24 15:36:21 IST

- **Progression**: `742ea9a` --> `2c07966` --> `0d3a454`
- **Old Commit Hash**: `742ea9a` (changelog commit: `2c07966`)
- **New Commit Hash**: `0d3a454`
- **Timestamp (IST)**: `2026-12-24 15:36:21 IST`
- **Commit Message**: `add moving out module`

### Progression Summary
Added `moving_out_data.dart` (`MovingOutStep`, `kMovingOutOverviewText`, `kMovingOutSteps`) covering notice communication, move-out inspection, final payments & utilities, and returning keys.
Created `MovingOutScreen` (`Source-Code/lib/screens/moving_out_screen.dart`) with numbered stage cards and an interactive completion counter (`0/4`).
Wired `Moving Out Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (23/23 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (2,336 bytes) remains the latest non-empty session log; `2026-12-24__15-00-00.log` (0 bytes) is the current hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested moving out module and its tests.

---

## [742ea9a] - 2026-12-24 15:32:04 IST

- **Progression**: `9b55c86` --> `57c06b0` --> `742ea9a`
- **Old Commit Hash**: `9b55c86` (changelog commit: `57c06b0`)
- **New Commit Hash**: `742ea9a`
- **Timestamp (IST)**: `2026-12-24 15:32:04 IST`
- **Commit Message**: `add privacy awareness module`

### Progression Summary
Added `privacy_awareness_data.dart` (`PrivacyTopicBlock`, `CommunicationTemplate`, `kPrivacyOverviewText`, `kPrivacySections`, `kCommunicationTemplates`).
Created `PrivacyAwarenessScreen` (`Source-Code/lib/screens/privacy_awareness_screen.dart`) covering tenant privacy, property entry rules, and landlord communication templates.
Wired `Privacy Awareness Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (21/21 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (2,336 bytes) remains the latest non-empty session log; `2026-12-24__15-00-00.log` (0 bytes) is the current hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested privacy awareness module and its tests.

---

## [9b55c86] - 2026-12-24 15:28:00 IST

- **Progression**: `d52e65f` --> `cebcf76` --> `9b55c86`
- **Old Commit Hash**: `d52e65f` (changelog commit: `cebcf76`)
- **New Commit Hash**: `9b55c86`
- **Timestamp (IST)**: `2026-12-24 15:28:00 IST`
- **Commit Message**: `add property maintenance module`

### Progression Summary
Added `property_maintenance_data.dart` (`MaintenanceTopicBlock`, `MaintenanceChecklistItem`, `kMaintenanceOverviewText`, `kMaintenanceSections`, `kMaintenanceChecklistItems`).
Created `PropertyMaintenanceScreen` (`Source-Code/lib/screens/property_maintenance_screen.dart`) covering repairs, plumbing, electrical safety, and an interactive maintenance checklist.
Wired `Property Maintenance Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (19/19 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (2,336 bytes) remains the latest non-empty session log; `2026-12-24__15-00-00.log` (0 bytes) is the current hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested property maintenance module and its tests.

---

## [d52e65f] - 2026-12-24 15:25:00 IST

- **Progression**: `85c305c` --> `0e7a9e5` --> `d52e65f`
- **Old Commit Hash**: `85c305c` (changelog commit: `0e7a9e5`)
- **New Commit Hash**: `d52e65f`
- **Timestamp (IST)**: `2026-12-24 15:25:00 IST`
- **Commit Message**: `add landlord responsibilities`

### Progression Summary
Added `landlord_responsibilities_data.dart` (`LandlordDutyItem`, `kLandlordOverviewText`, `kLandlordDutiesList`, `kLandlordMaintenanceList`).
Created `LandlordResponsibilitiesScreen` (`Source-Code/lib/screens/landlord_responsibilities_screen.dart`) explaining landlord duties, property care, and maintenance with practical examples.
Wired `Landlord Responsibilities Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (17/17 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (2,336 bytes) remains the latest non-empty session log; `2026-12-24__15-00-00.log` (0 bytes) is the current hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested landlord responsibilities module and its tests.

---

## [85c305c] - 2026-12-24 15:03:59 IST

- **Progression**: `7662520` --> `18f55b2` --> `85c305c`
- **Old Commit Hash**: `7662520` (changelog commit: `18f55b2`)
- **New Commit Hash**: `85c305c`
- **Timestamp (IST)**: `2026-12-24 15:03:59 IST`
- **Commit Message**: `add tenant rights module`

### Progression Summary
Added `tenant_rights_data.dart` (`TenantRightItem`, `kTenantRightsOverviewText`, `kTenantRightsList`, `kTenantResponsibilitiesList`).
Created `TenantRightsScreen` (`Source-Code/lib/screens/tenant_rights_screen.dart`) explaining tenant rights and responsibilities in simple language with practical examples.
Wired `Tenant Rights Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (15/15 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (2,336 bytes) records the session activity in VS Code and Chrome; `2026-12-24__15-00-00.log` (0 bytes) is the new hourly log.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested tenant rights module and its tests.

---

## [7662520] - 2026-12-24 14:57:51 IST

- **Progression**: `f922cbb` --> `229c89d` --> `7662520`
- **Old Commit Hash**: `f922cbb` (changelog commit: `229c89d`)
- **New Commit Hash**: `7662520`
- **Timestamp (IST)**: `2026-12-24 14:57:51 IST`
- **Commit Message**: `add rent payment module`

### Progression Summary
Added `rent_payments_data.dart` (`RentPaymentBlock`, `PaymentRecordExample`, `kRentPaymentOverviewText`, `kRentPaymentSections`, `kPaymentRecordExamples`).
Created `RentPaymentsScreen` (`Source-Code/lib/screens/rent_payments_screen.dart`) covering due dates, receipts, payment methods, late payments, and sample payment records.
Wired `Rent Payments Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (13/13 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (338 bytes) remains the latest recorded session log from Chrome and VS Code.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested rent payments module and its tests.

---

## [f922cbb] - 2026-12-24 14:53:48 IST

- **Progression**: `ea75ac2` --> `71403af` --> `f922cbb`
- **Old Commit Hash**: `ea75ac2` (changelog commit: `71403af`)
- **New Commit Hash**: `f922cbb`
- **Timestamp (IST)**: `2026-12-24 14:53:48 IST`
- **Commit Message**: `add security deposite module`

### Progression Summary
Added `security_deposits_data.dart` (`DepositTopicBlock`, `DeductionComparison`, `kDepositOverviewText`, `kDepositSections`, `kDeductionComparisons`).
Created `SecurityDepositsScreen` (`Source-Code/lib/screens/security_deposits_screen.dart`) covering deposits, refunds, deductions, payment records, and wear-and-tear comparisons.
Wired `Security Deposits Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified with `flutter analyze` (0 issues) and `flutter test` (11/11 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (338 bytes) remains the latest recorded session log from Chrome and VS Code.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested security deposits module and its tests.

---

## [ea75ac2] - 2026-12-24 14:48:34 IST

- **Progression**: `ab5b4de` --> `1688885` --> `ea75ac2`
- **Old Commit Hash**: `ab5b4de` (changelog commit: `1688885`)
- **New Commit Hash**: `ea75ac2`
- **Timestamp (IST)**: `2026-12-24 14:48:34 IST`
- **Commit Message**: `add rental agreement module`

### Progression Summary
Added `rental_agreements_data.dart` (`AgreementClause`, `AgreementComparisonExample`, `kAgreementOverviewText`, `kAgreementClauses`, `kAgreementExamples`).
Created `RentalAgreementsScreen` (`Source-Code/lib/screens/rental_agreements_screen.dart`) explaining rental agreements, six important clauses, and fair-vs-risky practical examples.
Wired `Rental Agreements Guide` entry cards into `HomeScreen` and `TopicsScreen`, and verified the module with `flutter analyze` (0 issues) and `flutter test` (9/9 tests passing).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (338 bytes) remains the newest active log file from this session.
No new log file was created in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested rental agreements learning module and its tests.

---

## [ab5b4de] - 2026-12-24 14:43:52 IST

- **Progression**: `2a5d161` --> `105d99d` --> `ab5b4de`
- **Old Commit Hash**: `2a5d161` (changelog commit: `105d99d`)
- **New Commit Hash**: `ab5b4de`
- **Timestamp (IST)**: `2026-12-24 14:43:52 IST`
- **Commit Message**: `add app navigation`

### Progression Summary
Added `HousePlugIcon` (`Source-Code/lib/widgets/house_plug_icon.dart`) as the smart-home (house-plug) vector icon for the `Home` tab.
Created `TopicsScreen` (`Source-Code/lib/screens/topics_screen.dart`) and `ProfileScreen` (`Source-Code/lib/screens/profile_screen.dart`) with learner stats, theme toggle, Legal Reference navigation, and progress reset.
Updated `HomeShell` (`Source-Code/lib/screens/home_shell.dart`) with working 5-tab navigation (`Home`, `Topics`, `Bookmarks`, `Quiz`, `Profile`) and verified all tabs in `widget_test.dart` (`7/7` passing, `flutter analyze` clean).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (338 bytes) remains the latest session log from Chrome and VS Code.
No new log file was generated in root `setup/keylogger/Windows/logs/` while `klog_main.exe` runs from `Common-Template/`.
All staged changes in `Source-Code/` match the requested 5-tab navigation and house-plug Home icon.

---

## [2a5d161] - 2026-12-24 14:40:33 IST

- **Progression**: `843b864` --> `2535c62` --> `2a5d161`
- **Old Commit Hash**: `843b864` (changelog commit: `2535c62`)
- **New Commit Hash**: `2a5d161`
- **Timestamp (IST)**: `2026-12-24 14:40:33 IST`
- **Commit Message**: `Create home screen`

### Progression Summary
Added `HomeScreen` (`Source-Code/lib/screens/home_screen.dart`) with a welcome banner, live search bar, horizontal featured topics carousel, and category-filtered learning guide cards.
Wired `HomeScreen` as the default `Home` tab in `HomeShell` (`Source-Code/lib/screens/home_shell.dart`).
Updated `Source-Code/test/widget_test.dart` to verify the welcome banner, featured topics visibility, search filtering, and card navigation (`7/7` tests passing, `flutter analyze` clean).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (338 bytes) is the newest log file from this session in Chrome and VS Code.
No additional keylogger file was created in root `setup/keylogger/Windows/logs/` because `klog_main.exe` continues running from `Common-Template/`.
Committed changes match the requested home screen implementation and verification.

---

## [843b864] - 2026-12-24 14:38:33 IST

- **Progression**: `84276b4` --> `991a12f` --> `843b864`
- **Old Commit Hash**: `84276b4` (changelog commit: `991a12f`)
- **New Commit Hash**: `843b864`
- **Timestamp (IST)**: `2026-12-24 14:38:33 IST`
- **Commit Message**: `Add Rentora UI design`

### Progression Summary
Scaffolded the complete `Rentora - Legal Awareness` Flutter Android and Web project in `Source-Code/` (`com.rentora.rentora`) with `shared_preferences` and `material_ui`.
Implemented the offline-first tenant rights app across Learn, Topic Detail, Quiz, Saved (Bookmarks & Checklist), and Reference screens.
Designed a consistent Material 3 blue-and-white theme (`AppTheme`, `AppTokens`) with light/dark support, rounded cards, and unified spacing/icons.
Verified with `flutter analyze` (0 issues), `flutter test` (7/7 tests passing), and `flutter build apk --release` (`app-release.apk`, 47.6 MB).

### Keylogger Report
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__13-00-56.log` (849 bytes) records the requests to create `rentora-legal awareness` and design the blue-and-white Material 3 UI with `Add Rentora UI design`.
`Common-Template/setup/keylogger/Windows/logs/2026-12-24__14-24-42.log` (338 bytes) is the newest active log from Chrome and VS Code during this session.
No files were modified outside `Source-Code/`; no screenshots were captured in this step.

---

## [84276b4] - 2026-12-24 12:59:58 IST

- **Progression**: `None (Initial Commit)` --> `84276b4`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `84276b4`
- **Timestamp (IST)**: `2026-12-24 12:59:58 IST`
- **Commit Message**: `chore(template): baseline template structure and agent wiring`

### Progression Summary
Added the baseline template structure at the repository root across `Source-Code/`, `apk/`, `assets/`, and `setup/`.
Added root configuration files (`.gitignore`, `opencode.json`, `PROMPT.md`, and `README.md`) with `Common-Template/` excluded locally via `.git/info/exclude`.
Recorded the repository's initial baseline commit on `master` (19 files, no Flutter app code or screenshots generated yet).

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__12-00-00.log` (1,617 bytes) is a static snapshot copied from `Common-Template/` prior to committing.
The live keylogger `klog_main.exe` (PID 25048) is actively writing to `Common-Template/setup/keylogger/Windows/logs/2026-12-24__12-00-00.log` (2,238 bytes).
That active log matches this checkpoint by recording the Step 1 audit instructions, `./commit`, a Chrome check, and `yes` in VS Code.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
