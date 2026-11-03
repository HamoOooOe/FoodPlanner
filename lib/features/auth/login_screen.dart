import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/view_state.dart';
import '../../core/theme/app_colors.dart';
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

  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignInPressed() {
    setState(() => _errorMessage = null);
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signIn(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
    }
  }

  void _onGooglePressed() {
    setState(() => _errorMessage = null);
    context.read<AuthCubit>().signInWithGoogle();
  }

  void _onGuestPressed() {
    setState(() => _errorMessage = null);
    context.read<AuthCubit>().continueAsGuest();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    return BlocConsumer<AuthCubit, ViewState<UserEntity>>(
      listener: (BuildContext context, ViewState<UserEntity> state) {
        if (state is ViewData<UserEntity>) {
          context.go(AppRoutes.home);
        } else if (state is ViewError<UserEntity>) {
          setState(() => _errorMessage = state.failure.message);
        }
      },
      builder: (BuildContext context, ViewState<UserEntity> state) {
        final bool isLoading = state is ViewLoading<UserEntity>;

        return Scaffold(
          backgroundColor: isDark ? AppColors.canvasDark : AppColors.canvas,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.lg,
                vertical: AppSizes.md,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: AppSizes.lg),

                    Text(
                      'Welcome back',
                      style: theme.textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.inkDark : AppColors.ink,
                      ),
                    ),
                    SizedBox(height: AppSizes.xs),
                    Text(
                      "Sign in to plan this week's meals.",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.inkSecondaryDark
                            : AppColors.inkSecondary,
                      ),
                    ),
                    SizedBox(height: AppSizes.lg),


                    if (_errorMessage != null) ...<Widget>[
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSizes.md,
                          vertical: AppSizes.sm,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.errorWashDark
                              : AppColors.errorWash,
                          borderRadius: BorderRadius.circular(AppSizes.r12),
                          border: Border.all(
                            color: AppColors.error.withValues(alpha: 0.6),
                          ),
                        ),
                        child: Row(
                          children:[
                            const Icon(
                              Icons.error_outline_rounded,
                              color: AppColors.error,
                              size: 20,
                            ),
                            SizedBox(width: AppSizes.xs),
                            Expanded(
                              child: Text(
                                _errorMessage!,
                                style: const TextStyle(
                                  color: AppColors.error,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: AppSizes.md),
                    ],


                    CustomTextFormField.email(
                      controller: _emailController,
                      hint: 'you@example.com',
                      enabled: !isLoading,
                    ),
                    SizedBox(height: AppSizes.md),


                    CustomTextFormField.password(
                      controller: _passwordController,
                      hint: '••••••••',
                      enabled: !isLoading,
                      onFieldSubmitted: (_) => _onSignInPressed(),
                    ),
                    SizedBox(height: AppSizes.xs),


                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Password reset link sent to your email.',
                                    ),
                                  ),
                                );
                              },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Forgot password?',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.accentDark
                                : AppColors.accent,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: AppSizes.lg),


                    FilledButton(
                      onPressed: isLoading ? null : _onSignInPressed,
                      style: FilledButton.styleFrom(
                        backgroundColor: isDark
                            ? AppColors.accentDark
                            : AppColors.accent,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: AppSizes.md),
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSizes.r16),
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
                              'Log in',
                              style: TextStyle(
                                fontSize: AppSizes.f16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    SizedBox(height: AppSizes.lg),

                    const CustomBorder(text: 'OR CONTINUE WITH'),
                    SizedBox(height: AppSizes.lg),

                    OutlinedButton.icon(
                      onPressed: isLoading ? null : _onGooglePressed,
                      icon: Image.network(
                        'https://fonts.gstatic.com/s/i/productlogos/googleg/v6/24px.svg',
                        width: 20,
                        height: 20,
                        errorBuilder:
                            (BuildContext ctx, Object err, StackTrace? stack) =>
                                const Icon(
                                  Icons.g_mobiledata_rounded,
                                  size: 24,
                                  color: Colors.redAccent,
                                ),
                      ),
                      label: Text(
                        'Continue with Google',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isDark ? AppColors.inkDark : AppColors.ink,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isDark
                            ? AppColors.surfaceDark
                            : Colors.white,
                        padding: EdgeInsets.symmetric(vertical: AppSizes.md),
                        side: BorderSide(
                          color: isDark
                              ? AppColors.hairlineDark
                              : AppColors.hairline,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppSizes.r16),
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
                          color: isDark
                              ? AppColors.inkSecondaryDark
                              : AppColors.inkSecondary,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    SizedBox(height: AppSizes.xl),


                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'New here? ',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isDark
                                ? AppColors.inkSecondaryDark
                                : AppColors.inkSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: isLoading
                              ? null
                              : () => context.push(AppRoutes.register),
                          child: Text(
                            'Create an account',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? AppColors.accentDark
                                  : AppColors.accent,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSizes.md),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
