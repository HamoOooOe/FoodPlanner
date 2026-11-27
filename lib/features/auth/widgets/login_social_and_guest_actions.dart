import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../auth_form_cubit.dart';
import '../../../core/constants/app_sizes_utils.dart';

/// Auxiliary actions on login: Google sign-in, switch to sign-up, and guest mode.
class LoginSocialAndGuestActions extends StatelessWidget {
  const LoginSocialAndGuestActions({
    super.key,
    required this.isLoading,
    required this.onLeaveAuth,
  });

  final bool isLoading;
  final VoidCallback onLeaveAuth;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: isLoading
              ? null
              : () => context.read<AuthFormCubit>().google(),
          icon: const Icon(Icons.g_mobiledata, size: 28),
          label: const Text('Continue with Google'),
        ),
        const SizedBox(height: AppSpacing.sm),
        TextButton(
          onPressed: isLoading ? null : () => context.push(Routes.signup),
          child: const Text('Create an account'),
        ),
        TextButton(
          style: TextButton.styleFrom(
            minimumSize: const Size.fromHeight(AppSpacing.minTarget),
          ),
          onPressed: isLoading
              ? null
              : () async {
                  final cubit = context.read<AuthFormCubit>();
                  await cubit.continueAsGuest();
                  if (context.mounted) onLeaveAuth();
                },
          child: const Text('Continue as Guest'),
        ),
      ],
    );
  }
}
