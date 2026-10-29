import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodplanner/utils/app_sizes.dart';
import 'package:foodplanner/utils/app_validators.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onFieldSubmitted,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    this.isPassword = false,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  });

  const CustomTextFormField.email({
    super.key,
    required this.controller,
    this.label = 'Email',
    this.hint = 'you@example.com',
    this.validator = AppValidators.email,
    this.onFieldSubmitted,
    this.enabled = true,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  }) :
       keyboardType = TextInputType.emailAddress,
       textInputAction = TextInputAction.next,
       autofillHints = const [AutofillHints.email],
       prefixIcon = const Icon(Icons.email_outlined),
       suffixIcon = null,
       isPassword = false;

  const CustomTextFormField.password({
    super.key,
    required this.controller,
    this.label = 'Password',
    this.hint = '********',
    this.validator = AppValidators.password,

    this.onFieldSubmitted,
    this.enabled = true,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.autofillHints = const [AutofillHints.password],
  }) :
       keyboardType = TextInputType.visiblePassword,
       textInputAction = TextInputAction.done,
       prefixIcon = const Icon(Icons.lock_outline),
       suffixIcon = null,
       isPassword = true;

  final TextEditingController controller;
  final String label;
  final String? hint;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;

  final ValueChanged<String>? onFieldSubmitted;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool enabled;
  final bool isPassword;
  final AutovalidateMode autovalidateMode;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(AppSizes.r12);
    final isEmail = widget.keyboardType == TextInputType.emailAddress;

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    return TextFormField(
      controller: widget.controller,
      enabled: widget.enabled,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      keyboardType: widget.keyboardType,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      onFieldSubmitted: widget.onFieldSubmitted,
      obscureText: widget.isPassword && _obscure,
      autocorrect: !(widget.isPassword || isEmail),
      enableSuggestions: !widget.isPassword,
      inputFormatters: [
        if (isEmail) FilteringTextInputFormatter.deny(RegExp(r'\s')),
      ],
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? IconButton(
                tooltip: _obscure ? 'Show password' : 'Hide password',
                icon: Icon(
                  _obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : widget.suffixIcon,
        border: border(colors.outlineVariant),
        enabledBorder: border(colors.outlineVariant),
        focusedBorder: border(colors.primary, 2),
        errorBorder: border(colors.error),
        focusedErrorBorder: border(colors.error, 2),
        disabledBorder: border(colors.outlineVariant.withValues(alpha: 0.5)),
      ),
    );
  }
}
