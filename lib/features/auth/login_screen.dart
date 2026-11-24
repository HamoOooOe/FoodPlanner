import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/routes.dart';
import '../../core/theme/app_theme.dart';
import '../../core/validators.dart';
import '../../domain/repositories/repositories.dart';
import 'auth_form_cubit.dart';
import 'widgets/auth_error_box.dart';
import 'widgets/auth_header.dart';
import 'widgets/auth_submit_button.dart';
import 'widgets/login_social_and_guest_actions.dart';
import 'widgets/password_form_field.dart';

/// Pops back to the previous screen (guest upgrade) or goes Home.
void _leaveAuth(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(Routes.home);
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (ctx) => AuthFormCubit(ctx.read<AuthRepository>()),
    child: const _LoginView(),
  );
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_form.currentState?.validate() ?? false) {
      context.read<AuthFormCubit>().signIn(_email.text, _password.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthFormCubit, AuthFormState>(
      listener: (context, state) {
        if (state.success) _leaveAuth(context);
      },
      builder: (context, state) => Scaffold(
        appBar: context.canPop() ? AppBar() : null,
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Form(
                  key: _form,
                  child: AutofillGroup(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const AuthHeader(
                          title: 'Welcome back',
                          subtitle: 'Sign in to save favorites and plan your week.',
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        TextFormField(
                          controller: _email,
                          enabled: !state.loading,
                          keyboardType: TextInputType.emailAddress,
                          autofillHints: const [AutofillHints.email],
                          textInputAction: TextInputAction.next,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          validator: Validators.email,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        PasswordFormField(
                          controller: _password,
                          enabled: !state.loading,
                          onFieldSubmitted: (_) => _submit(),
                        ),
                        AuthErrorBox(error: state.error),
                        const SizedBox(height: AppSpacing.lg),
                        AuthSubmitButton(
                          label: 'Log in',
                          isLoading: state.loading,
                          onPressed: _submit,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        LoginSocialAndGuestActions(
                          isLoading: state.loading,
                          onLeaveAuth: () => _leaveAuth(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
