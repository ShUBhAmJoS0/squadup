// Widget tests for the SquadUp dashboard.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:squadup/pages/dashboard_page.dart';
import 'package:squadup/theme/app_theme.dart';

// Builds the dashboard with the app theme on a tall phone sized screen,
// so every section of the page is visible without scrolling.
Future<void> pumpDashboard(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1170, 3000); // 390 x 1000 logical
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const DashboardPage(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('dashboard shows the dummy data from the design', (tester) async {
    await pumpDashboard(tester);

    // Header
    expect(find.text('SquadUp'), findsOneWidget);

    // Stats
    expect(find.text('Squads joined'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Online friends'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.text('Open invites'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Reputation'), findsOneWidget);
    expect(find.text('4.8'), findsOneWidget);

    // Recommended squads
    expect(find.text('Recommended squads'), findsOneWidget);
    expect(find.text('Valorant · Immortal push'), findsOneWidget);
    expect(find.text('4/5 · needs Controller'), findsOneWidget);
    expect(find.text('92% match'), findsOneWidget);
    expect(find.text('Apex ranked grind'), findsOneWidget);
    expect(find.text('2/3 · mic required'), findsOneWidget);
    expect(find.text('88% match'), findsOneWidget);

    // Pending invites
    expect(find.text('Pending invites'), findsOneWidget);
    expect(find.text('NightOwls'), findsOneWidget);
    expect(find.text('Valorant · from Suman_T'), findsOneWidget);
    expect(find.text('Dota stack'), findsOneWidget);
    expect(find.text('from Bikash.R'), findsOneWidget);
    expect(find.text('Accept'), findsNWidgets(2));

    // Upcoming sessions
    expect(find.text('Upcoming sessions'), findsOneWidget);
    expect(find.text('Ranked 5-stack · Valorant'), findsOneWidget);
    expect(find.text('Today · 8:00 PM'), findsOneWidget);
  });

  testWidgets('bottom navigation switches between the five tabs', (
    tester,
  ) async {
    await pumpDashboard(tester);

    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 0);

    await tester.tap(find.text('Find'));
    await tester.pumpAndSettle();
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 1);

    await tester.tap(find.text('Squads'));
    await tester.pumpAndSettle();
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 2);

    await tester.tap(find.text('Chat'));
    await tester.pumpAndSettle();
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 3);

    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 4);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 0);
  });

  testWidgets('Find squad button opens the Find tab', (tester) async {
    await pumpDashboard(tester);

    await tester.tap(find.text('Find squad'));
    await tester.pumpAndSettle();

    expect(tester.widget<IndexedStack>(find.byType(IndexedStack)).index, 1);
  });

  testWidgets('accepting an invite updates the stats and removes the invite', (
    tester,
  ) async {
    await pumpDashboard(tester);

    await tester.tap(find.text('Accept').first);
    await tester.pumpAndSettle();

    // The accepted invite is gone and the numbers are updated.
    expect(find.text('NightOwls'), findsNothing);
    expect(find.text('Dota stack'), findsOneWidget);
    expect(find.text('Accept'), findsOneWidget);
    expect(find.text('5'), findsOneWidget); // squads joined: 4 + 1
    expect(find.text('1'), findsOneWidget); // open invites: 2 - 1

    // A snackbar confirms the action.
    expect(find.text('You joined NightOwls'), findsOneWidget);

    // Let the snackbar timer finish so no timer is left pending.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('dashboard fits a small phone screen without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(960, 1600); // 320 x 533 logical
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const DashboardPage(),
      ),
    );
    await tester.pumpAndSettle();

    // No overflow or layout errors were thrown.
    expect(tester.takeException(), isNull);

    // All five bottom navigation tabs are still there.
    for (final String label in ['Home', 'Find', 'Squads', 'Chat', 'More']) {
      expect(find.text(label), findsOneWidget);
    }
  });
}
