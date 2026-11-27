import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/routes.dart';
import '../../core/validators.dart';
import '../../core/widgets/custom_text_form_field.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_form_cubit.dart';
import 'widgets/auth_error_box.dart';
import 'widgets/auth_header.dart';
import 'widgets/auth_submit_button.dart';
import 'widgets/login_social_and_guest_actions.dart';
import '../../core/constants/app_sizes_utils.dart';

void _leaveAuth(BuildContext context) {
  if (context.canPop()) {
    context.pop();
  } else {
    context.go(Routes.home);
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit(BuildContext ctx) {
    if (_form.currentState?.validate() ?? false) {
      ctx.read<AuthFormCubit>().signIn(_email.text, _password.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) => AuthFormCubit(ctx.read<AuthRepository>()),
      child: BlocConsumer<AuthFormCubit, AuthFormState>(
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
                            subtitle:
                                'Sign in to save favorites and plan your week.',
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          CustomTextFormField(
                            controller: _email,
                            enabled: !state.loading,
                            labelText: 'Email',
                            prefixIcon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            autofillHints: const [AutofillHints.email],
                            textInputAction: TextInputAction.next,
                            validator: Validators.email,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          CustomTextFormField(
                            controller: _password,
                            enabled: !state.loading,
                            labelText: 'Password',
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            autofillHints: const [AutofillHints.password],
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) => _submit(context),
                            validator: Validators.password,
                          ),
                          AuthErrorBox(error: state.error),
                          const SizedBox(height: AppSpacing.lg),
                          AuthSubmitButton(
                            label: 'Log in',
                            isLoading: state.loading,
                            onPressed: () => _submit(context),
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
      ),
    );
  }
}
