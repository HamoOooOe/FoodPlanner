import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/app.dart';
import 'package:foodplanner/core/router/app_router.dart';
import 'package:foodplanner/core/state/view_state.dart';
import 'package:foodplanner/core/theme/app_theme.dart';
import 'package:foodplanner/data/fakes/fakes.dart';
import 'package:foodplanner/domain/repositories/repositories.dart';
import 'package:foodplanner/features/options/about_screen.dart';
import 'package:foodplanner/features/options/cubit/about_cubit.dart';
import 'package:foodplanner/features/options/developers.dart';
import 'package:package_info_plus/package_info_plus.dart';

PackageInfo _info() => PackageInfo(
  appName: 'Food Planner',
  packageName: 'com.example.foodplanner',
  version: '1.2.3',
  buildNumber: '45',
);

void main() {
  group('AboutCubit', () {
    blocTest<AboutCubit, ViewState<String>>(
      'emits Loading then the version string',
      build: () => AboutCubit(() async => _info()),
      act: (AboutCubit cubit) => cubit.load(),
      expect: () => <ViewState<String>>[
        const ViewLoading<String>(),
        const ViewData<String>('1.2.3 (45)'),
      ],
    );

    blocTest<AboutCubit, ViewState<String>>(
      'emits Error when the platform call fails',
      build: () => AboutCubit(() async => throw StateError('no platform')),
      act: (AboutCubit cubit) => cubit.load(),
      verify: (AboutCubit cubit) =>
          expect(cubit.state, isA<ViewError<String>>()),
    );
  });

  testWidgets('About shows version, five developers and the Lottie credit', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(googleFonts: false),
        home: BlocProvider<AboutCubit>(
          create: (BuildContext context) =>
              AboutCubit(() async => _info())..load(),
          child: const AboutScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Version 1.2.3 (45)'), findsOneWidget);
    expect(kDevelopers, hasLength(5));
    for (final dev in kDevelopers) {
      await tester.scrollUntilVisible(find.text(dev.name), 200);
      expect(find.text(dev.name), findsOneWidget);
      expect(find.text(dev.role), findsOneWidget);
    }
    await tester.scrollUntilVisible(find.text(AboutScreen.lottieCredit), 200);
    expect(find.text(AboutScreen.lottieCredit), findsOneWidget);
  });

  group('Options menu in the shell app bar', () {
    Future<void> openApp(WidgetTester tester) async {
      PackageInfo.setMockInitialValues(
        appName: 'Food Planner',
        packageName: 'com.example.foodplanner',
        version: '1.2.3',
        buildNumber: '45',
        buildSignature: '',
      );
      await tester.pumpWidget(
        MultiRepositoryProvider(
          providers: <RepositoryProvider<Object>>[
            RepositoryProvider<AuthRepository>(
              create: (BuildContext context) =>
                  FakeAuthRepository(initialUser: FakeData.mockUser),
            ),
          ],
          child: FoodPlannerApp(
            router: buildRouter(initialLocation: '/home'),
            googleFonts: false,
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('appears on every tab', (WidgetTester tester) async {
      await openApp(tester);
      for (final tab in <String>[
        'Home',
        'Search',
        'Favorites',
        'Planner',
        'Profile',
      ]) {
        await tester.tap(
          find.descendant(
            of: find.byType(NavigationBar),
            matching: find.text(tab),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byTooltip('Options'), findsOneWidget, reason: tab);
      }
    });

    testWidgets('About opens from the menu', (WidgetTester tester) async {
      await openApp(tester);
      await tester.tap(find.byTooltip('Options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('About'));
      await tester.pumpAndSettle();
      expect(find.text('Developers'), findsOneWidget);
      expect(find.text('Version 1.2.3 (45)'), findsOneWidget);
    });

    testWidgets('Logout (stub) shows a message', (WidgetTester tester) async {
      await openApp(tester);
      await tester.tap(find.byTooltip('Options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Logout'));
      await tester.pump();
      expect(find.text('Logout is coming soon.'), findsOneWidget);
    });
  });
}
