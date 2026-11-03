import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodplanner/core/theme/app_colors.dart';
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
    this.onChanged,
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
    this.onChanged,
    this.enabled = true,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
  }) : keyboardType = TextInputType.emailAddress,
       textInputAction = TextInputAction.next,
       autofillHints = const <String>[AutofillHints.email],
       prefixIcon = null,
       suffixIcon = null,
       isPassword = false;

  const CustomTextFormField.password({
    super.key,
    required this.controller,
    this.label = 'Password',
    this.hint = 'Create a password',
    this.validator = AppValidators.password,
    this.onFieldSubmitted,
    this.onChanged,
    this.enabled = true,
    this.autovalidateMode = AutovalidateMode.onUserInteraction,
    this.autofillHints = const <String>[AutofillHints.password],
  }) : keyboardType = TextInputType.visiblePassword,
       textInputAction = TextInputAction.done,
       prefixIcon = null,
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
  final ValueChanged<String>? onChanged;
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
  String? _errorText;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final BorderRadius radius = BorderRadius.circular(AppSizes.r12);
    final bool isEmail = widget.keyboardType == TextInputType.emailAddress;
    final bool hasError = _errorText != null && _errorText!.isNotEmpty;

    final Color fillColor = hasError
        ? (isDark
              ? AppColors.errorWashDark
              : AppColors.errorWash.withValues(alpha: 0.45))
        : (isDark ? AppColors.surfaceDark : Colors.white);

    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color, width: width),
        );

    final String emailText = widget.controller.text.trim();
    final bool isEmailValid =
        isEmail &&
        emailText.isNotEmpty &&
        AppValidators.email(emailText) == null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        // External label matching Figma
        Text(
          widget.label,
          style: theme.textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: isDark ? AppColors.inkDark : AppColors.ink,
          ),
        ),
        SizedBox(height: AppSizes.xs),

        // Text field
        TextFormField(
          controller: widget.controller,
          enabled: widget.enabled,
          validator: (String? val) {
            final String? res = widget.validator?.call(val);
            if (res != _errorText) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) setState(() => _errorText = res);
              });
            }
            return res;
          },
          autovalidateMode: widget.autovalidateMode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          autofillHints: widget.autofillHints,
          onFieldSubmitted: widget.onFieldSubmitted,
          onChanged: (String val) {
            widget.onChanged?.call(val);
            if (_errorText != null) {
              final String? res = widget.validator?.call(val);
              if (res != _errorText && mounted) {
                setState(() => _errorText = res);
              }
            }
          },
          obscureText: widget.isPassword && _obscure,
          autocorrect: !(widget.isPassword || isEmail),
          enableSuggestions: !widget.isPassword,
          inputFormatters: <TextInputFormatter>[
            if (isEmail) FilteringTextInputFormatter.deny(RegExp(r'\s')),
          ],
          style: theme.textTheme.bodyMedium?.copyWith(
            color: hasError
                ? AppColors.error
                : (isDark ? AppColors.inkDark : AppColors.ink),
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: fillColor,
            hintText: widget.hint,
            hintStyle: theme.textTheme.bodyMedium?.copyWith(
              color: isDark ? AppColors.inkTertiaryDark : AppColors.inkTertiary,
            ),
            prefixIcon: widget.prefixIcon,
            suffixIcon: widget.isPassword
                ? IconButton(
                    tooltip: _obscure ? 'Show password' : 'Hide password',
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                      size: 20,
                      color: isDark
                          ? AppColors.inkSecondaryDark
                          : AppColors.inkSecondary,
                    ),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  )
                : widget.suffixIcon,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.md,
              vertical: AppSizes.md,
            ),
            border: border(
              isDark ? AppColors.hairlineDark : AppColors.hairline,
            ),
            enabledBorder: border(
              hasError
                  ? AppColors.error
                  : (isDark ? AppColors.hairlineDark : AppColors.hairline),
            ),
            focusedBorder: border(
              hasError ? AppColors.error : AppColors.accent,
              hasError ? 1.5 : 1.5,
            ),
            errorBorder: border(AppColors.error),
            focusedErrorBorder: border(AppColors.error, 1.5),
            errorStyle: const TextStyle(
              color: AppColors.error,
              fontSize: 12,
              height: 1.3,
            ),
          ),
        ),


        if (isEmailValid && !hasError)
          Padding(
            padding: const EdgeInsets.only(top: 4.0, left: 4.0),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.check_circle_outline_rounded,
                  size: 14,
                  color: AppColors.support,
                ),
                const SizedBox(width: 4.0),
                Text(
                  'Looks good',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.support,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
