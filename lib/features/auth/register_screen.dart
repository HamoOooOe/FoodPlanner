import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_routes.dart';
import '../../core/state/view_state.dart';
import '../../core/theme/app_radius.dart';
import '../../domain/models/user_entity.dart';
import '../../utils/app_sizes.dart';
import '../../utils/app_validators.dart';
import 'cubit/auth_cubit.dart';
import 'widgets/custom_text_form_filed.dart';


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

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthCubit>().signUp(
        email: _emailController.text,
        password: _passwordController.text,
        displayName: _nameController.text,
      );
    }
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
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
          ),
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSizes.lg,
                  vertical: AppSizes.sm,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      // Header
                      Icon(
                        Icons.app_registration_rounded,
                        size: AppSizes.h56,
                        color: colors.primary,
                      ),
                      SizedBox(height: AppSizes.sm),
                      Text(
                        'Create Account',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSizes.xs),
                      Text(
                        'Join us and start planning delicious meals',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                      SizedBox(height: AppSizes.xl),

                      // Name Field
                      CustomTextFormField(
                        controller: _nameController,
                        label: 'Full Name',
                        hint: 'John Doe',
                        prefixIcon: const Icon(Icons.person_outline),
                        validator: AppValidators.required,
                        enabled: !isLoading,
                        textInputAction: TextInputAction.next,
                      ),
                      SizedBox(height: AppSizes.md),


                      CustomTextFormField.email(
                        controller: _emailController,
                        enabled: !isLoading,
                      ),
                      SizedBox(height: AppSizes.md),


                      CustomTextFormField.password(
                        controller: _passwordController,
                        enabled: !isLoading,
                      ),
                      SizedBox(height: AppSizes.md),

                      CustomTextFormField.password(
                        controller: _confirmPasswordController,
                        label: 'Confirm Password',
                        enabled: !isLoading,
                        validator: (String? value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm your password';
                          }
                          if (value != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                        onFieldSubmitted: (_) => _onSignUpPressed(),
                      ),
                      SizedBox(height: AppSizes.xl),

                      FilledButton(
                        onPressed: isLoading ? null : _onSignUpPressed,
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
                                'Create Account',
                                style: TextStyle(
                                  fontSize: AppSizes.f16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                      SizedBox(height: AppSizes.lg),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Text(
                            'Already have an account?',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          TextButton(
                            onPressed: isLoading ? null : () => context.pop(),
                            child: const Text(
                              'Sign In',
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
