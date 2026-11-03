import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/view_state.dart';
import '../../core/theme/app_radius.dart';
import '../../domain/models/user_entity.dart';
import '../../utils/app_sizes.dart';
import 'cubit/auth_cubit.dart';
import 'widgets/custom_border.dart';
import 'widgets/custom_text_form_filed.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignInPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signIn(
        email: _emailController.text,
        password: _passwordController.text,
      );
    }
  }

  void _onGooglePressed() {
    context.read<AuthCubit>().signInWithGoogle();
  }

  void _onGuestPressed() {
    context.read<AuthCubit>().continueAsGuest();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final ColorScheme colors = theme.colorScheme;

    return BlocConsumer<AuthCubit, ViewState<UserEntity>>(
      listener: (BuildContext context, ViewState<UserEntity> state) {
        if (state is ViewData<UserEntity>) {
          context.go(AppRoutes.home);
        } else if (state is ViewError<UserEntity>) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.failure.message),
              backgroundColor: colors.error,
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      builder: (BuildContext context, ViewState<UserEntity> state) {
        final bool isLoading = state is ViewLoading<UserEntity>;

        return Scaffold(
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.lg,
                  vertical: AppSizes.xl,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Icon(
                        Icons.restaurant_menu_rounded,
                        size: AppSizes.h64,
                        color: colors.primary,
                      ),
                      SizedBox(height: AppSizes.sm),
                      Text(
                        'Welcome Back',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSizes.xs),
                      Text(
                        'Plan your meals and cook delicious recipes',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: AppSizes.xl),

                      CustomTextFormField.email(
                        controller: _emailController,
                        enabled: !isLoading,
                      ),
                      SizedBox(height: AppSizes.md),

                      CustomTextFormField.password(
                        controller: _passwordController,
                        enabled: !isLoading,
                        onFieldSubmitted: (_) => _onSignInPressed(),
                      ),
                      SizedBox(height: AppSizes.lg),

                      FilledButton(
                        onPressed: isLoading ? null : _onSignInPressed,
                        style: FilledButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: AppSizes.md),
                          shape: const RoundedRectangleBorder(
                            borderRadius: AppRadius.mdAll,
                          ),
                        ),
                        child: isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                'Sign In',
                                style: TextStyle(
                                  fontSize: AppSizes.f16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                      SizedBox(height: AppSizes.md),


                      const CustomBorder(text: 'OR'),
                      SizedBox(height: AppSizes.md),

                      OutlinedButton.icon(
                        onPressed: isLoading ? null : _onGooglePressed,
                        icon: const Icon(Icons.g_mobiledata_rounded, size: 28),
                        label: const Text('Sign in with Google'),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: AppSizes.md),
                          shape: const RoundedRectangleBorder(
                            borderRadius: AppRadius.mdAll,
                          ),
                        ),
                      ),
                      SizedBox(height: AppSizes.sm),

                      TextButton(
                        onPressed: isLoading ? null : _onGuestPressed,
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: AppSizes.sm),
                        ),
                        child: Text(
                          'Continue as Guest',
                          style: TextStyle(
                            color: colors.secondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: AppSizes.lg),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children:[
                          Text(
                            "Don't have an account?",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          TextButton(
                            onPressed: isLoading
                                ? null
                                : () => context.push(AppRoutes.register),
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
