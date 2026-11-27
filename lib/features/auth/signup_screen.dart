import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/routes.dart';
import '../../core/validators.dart';
import '../../core/widgets/custom_text_form_field.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_form_cubit.dart';
import 'widgets/auth_error_box.dart';
import 'widgets/auth_submit_button.dart';
import '../../core/constants/app_sizes_utils.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit(BuildContext ctx) {
    if (_form.currentState?.validate() ?? false) {
      ctx.read<AuthFormCubit>().signUp(
        _name.text,
        _email.text,
        _password.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (ctx) => AuthFormCubit(ctx.read<AuthRepository>()),
      child: BlocConsumer<AuthFormCubit, AuthFormState>(
        listener: (context, state) {
          if (!state.success) return;
          final router = GoRouter.of(context);
          router.pop();
          if (router.canPop()) {
            router.pop();
          } else {
            router.go(Routes.home);
          }
        },
        builder: (context, state) => Scaffold(
          appBar: AppBar(title: const Text('Create account')),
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
                          CustomTextFormField(
                            controller: _name,
                            enabled: !state.loading,
                            labelText: 'Name',
                            prefixIcon: Icons.person_outline,
                            textCapitalization: TextCapitalization.words,
                            autofillHints: const [AutofillHints.name],
                            textInputAction: TextInputAction.next,
                            validator: Validators.name,
                          ),
                          const SizedBox(height: AppSpacing.md),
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
                            autofillHints: const [AutofillHints.newPassword],
                            textInputAction: TextInputAction.next,
                            validator: Validators.password,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          CustomTextFormField(
                            controller: _confirm,
                            enabled: !state.loading,
                            labelText: 'Confirm password',
                            prefixIcon: Icons.lock_outline,
                            isPassword: true,
                            autofillHints: const [AutofillHints.newPassword],
                            textInputAction: TextInputAction.done,
                            onFieldSubmitted: (_) {
                              TextInput.finishAutofillContext();
                              _submit(context);
                            },
                            validator: Validators.confirm(() => _password.text),
                          ),
                          AuthErrorBox(error: state.error),
                          const SizedBox(height: AppSpacing.xl),
                          AuthSubmitButton(
                            label: 'Sign up',
                            isLoading: state.loading,
                            onPressed: () => _submit(context),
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
