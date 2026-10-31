import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foodplanner/core/router/app_routes.dart';
import 'package:foodplanner/core/theme/app_theme.dart';
import 'package:foodplanner/data/fakes/fakes.dart';
import 'package:foodplanner/domain/models/models.dart';
import 'package:foodplanner/features/profile/cubit/profile_cubit.dart';
import 'package:foodplanner/features/profile/profile_screen.dart';
import 'package:go_router/go_router.dart';

Widget _app(UserEntity? user) {
  final router = GoRouter(
    initialLocation: AppRoutes.profile,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.profile,
        builder: (BuildContext context, GoRouterState state) => Scaffold(
          body: BlocProvider<ProfileCubit>(
            create: (BuildContext context) =>
                ProfileCubit(FakeAuthRepository(initialUser: user))..load(),
            child: const ProfileScreen(),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (BuildContext context, GoRouterState state) =>
            const Text('FAVORITES ROUTE'),
      ),
      GoRoute(
        path: AppRoutes.planner,
        builder: (BuildContext context, GoRouterState state) =>
            const Text('PLANNER ROUTE'),
      ),
    ],
  );
  return MaterialApp.router(
    theme: AppTheme.light(googleFonts: false),
    routerConfig: router,
  );
}

void main() {
  testWidgets('shows the mock user and the three buttons', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(FakeData.mockUser));
    await tester.pumpAndSettle();

    expect(find.text('Mohamed'), findsOneWidget);
    expect(find.text('mohamed@example.com'), findsOneWidget);
    expect(find.text('Favorite Meals'), findsOneWidget);
    expect(find.text('Planned Meals'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);
  });

  testWidgets('shows Guest when nobody is signed in', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(null));
    await tester.pumpAndSettle();
    expect(find.text('Guest'), findsOneWidget);
  });

  testWidgets('Favorite Meals opens the favorites route', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(FakeData.mockUser));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Favorite Meals'));
    await tester.pumpAndSettle();
    expect(find.text('FAVORITES ROUTE'), findsOneWidget);
  });

  testWidgets('Planned Meals opens the planner route', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_app(FakeData.mockUser));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Planned Meals'));
    await tester.pumpAndSettle();
    expect(find.text('PLANNER ROUTE'), findsOneWidget);
  });

  testWidgets('Logout (stub) shows a message', (WidgetTester tester) async {
    await tester.pumpWidget(_app(FakeData.mockUser));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Logout'));
    await tester.pump();
    expect(find.text('Logout is coming soon.'), findsOneWidget);
  });
}
