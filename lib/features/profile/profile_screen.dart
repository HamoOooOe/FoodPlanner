import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/view_state.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/widgets.dart';
import '../../domain/models/models.dart';
import '../options/logout_action.dart';
import 'cubit/profile_cubit.dart';

/// Profile tab: avatar, name, email and three buttons
/// (Favorite Meals, Planned Meals, Logout).
///
/// The shell owns the app bar, so this screen has none.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit, ViewState<UserEntity>>(
      builder: (BuildContext context, ViewState<UserEntity> state) =>
          switch (state) {
            ViewLoading<UserEntity>() => const AppLoadingIndicator(),
            ViewData<UserEntity>(:final UserEntity data) => _ProfileBody(
              user: data,
            ),
            ViewEmpty<UserEntity>() => const _ProfileBody(user: null),
            ViewError<UserEntity>(:final failure) => AppErrorWidget(
              failure: failure,
              onRetry: () => context.read<ProfileCubit>().load(),
            ),
          },
    );
  }
}

class _ProfileBody extends StatelessWidget {
  const _ProfileBody({required this.user});

  /// Null means guest.
  final UserEntity? user;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isGuest = user == null || user!.isAnonymous;
    final String name = isGuest ? 'Guest' : (user?.displayName ?? 'User');
    final String? email = isGuest ? null : user?.email;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      children: <Widget>[
        const SizedBox(height: AppSpacing.md),
        Center(
          child: CircleAvatar(
            radius: 48,
            backgroundColor: theme.colorScheme.primaryContainer,
            child: Icon(
              Icons.person,
              size: 56,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          name,
          style: theme.textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        if (email != null) ...<Widget>[
          const SizedBox(height: AppSpacing.xxs),
          Text(email, textAlign: TextAlign.center),
        ],
        const SizedBox(height: AppSpacing.xl),
        _ProfileButton(
          icon: Icons.favorite_border,
          label: 'Favorite Meals',
          onTap: () => context.go(AppRoutes.favorites),
        ),
        const SizedBox(height: AppSpacing.sm),
        _ProfileButton(
          icon: Icons.calendar_month_outlined,
          label: 'Planned Meals',
          onTap: () => context.go(AppRoutes.planner),
        ),
        const SizedBox(height: AppSpacing.sm),
        _ProfileButton(
          icon: isGuest ? Icons.login : Icons.logout,
          label: isGuest ? 'Sign In' : 'Logout',
          color: isGuest ? theme.colorScheme.primary : theme.colorScheme.error,
          onTap: () => requestLogout(context),
        ),
      ],
    );
  }
}

class _ProfileButton extends StatelessWidget {
  const _ProfileButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final Color tint = color ?? Theme.of(context).colorScheme.onSurface;
    return Card(
      child: ListTile(
        minTileHeight: 56,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdAll),
        leading: Icon(icon, color: tint),
        title: Text(
          label,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(color: tint),
        ),
        trailing: Icon(Icons.chevron_right, color: tint),
        onTap: onTap,
      ),
    );
  }
}
