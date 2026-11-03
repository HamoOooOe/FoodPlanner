import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/view_state.dart';
import '../../core/theme/app_colors.dart';
import '../../domain/models/user_entity.dart';
import '../../utils/app_sizes.dart';
import '../../utils/app_validators.dart';
import 'cubit/auth_cubit.dart';
import 'widgets/custom_text_form_filed.dart';
import 'widgets/password_strength_bar.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  String? _errorMessage;
  String _currentPassword = '';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed() {
    setState(() => _errorMessage = null);
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        displayName: _nameController.text.trim(),
      );
    }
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
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: isDark ? AppColors.inkDark : AppColors.ink,
              ),
              onPressed: () => context.pop(),
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: AppSizes.lg,
                vertical: AppSizes.xs,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children:[

                    Text(
                      'Create your account',
                      style: theme.textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.inkDark : AppColors.ink,
                      ),
                    ),
                    SizedBox(height: AppSizes.xs),
                    Text(
                      'Save favorites and plan meals across devices.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.inkSecondaryDark
                            : AppColors.inkSecondary,
                      ),
                    ),
                    SizedBox(height: AppSizes.lg),

                    if (_errorMessage != null) ...[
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

                    CustomTextFormField(
                      controller: _nameController,
                      label: 'Full name',
                      hint: 'Mohamed Moussa',
                      validator: AppValidators.required,
                      enabled: !isLoading,
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: AppSizes.md),

                    CustomTextFormField.email(
                      controller: _emailController,
                      hint: 'you@example.com',
                      enabled: !isLoading,
                    ),
                    SizedBox(height: AppSizes.md),

                    CustomTextFormField.password(
                      controller: _passwordController,
                      hint: 'Create a password',
                      enabled: !isLoading,
                      onChanged: (String val) {
                        setState(() => _currentPassword = val);
                      },
                    ),

                    PasswordStrengthBar(password: _currentPassword),
                    SizedBox(height: AppSizes.md),


                    CustomTextFormField.password(
                      controller: _confirmPasswordController,
                      label: 'Confirm password',
                      hint: 'Repeat password',
                      enabled: !isLoading,
                      validator: (String? value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != _passwordController.text) {
                          return "Passwords don't match";
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) => _onSignUpPressed(),
                    ),
                    SizedBox(height: AppSizes.lg),

                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.inkTertiaryDark
                              : AppColors.inkTertiary,
                          fontSize: 12,
                        ),
                        children: <TextSpan>[
                          const TextSpan(
                            text: 'By continuing you agree to the ',
                          ),
                          TextSpan(
                            text: 'Terms',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? AppColors.accentDark
                                  : AppColors.accent,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Terms of Service'),
                                  ),
                                );
                              },
                          ),
                          const TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isDark
                                  ? AppColors.accentDark
                                  : AppColors.accent,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Privacy Policy'),
                                  ),
                                );
                              },
                          ),
                          const TextSpan(text: '.'),
                        ],
                      ),
                    ),
                    SizedBox(height: AppSizes.lg),

                    FilledButton(
                      onPressed: isLoading ? null : _onSignUpPressed,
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
                              'Create account',
                              style: TextStyle(
                                fontSize: AppSizes.f16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                    SizedBox(height: AppSizes.xl),


                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: isDark
                                ? AppColors.inkSecondaryDark
                                : AppColors.inkSecondary,
                          ),
                        ),
                        GestureDetector(
                          onTap: isLoading ? null : () => context.pop(),
                          child: Text(
                            'Log in',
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
