import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../generated/l10n.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    this.hintText,
    required this.textInputType,
     this.validator,
    this.icon,
    this.suffixIcon,
    this.initialValue,
    this.maxLines,
    this.onChanged,
    this.minLines,
    this.controller,
    this.labelText,
    this.inputFormatters,
    this.hintWidget,
    this.enabled = true,
  });
  final String? labelText;
  final int? maxLines;
  final IconData? icon;
  final Widget? suffixIcon;
  final String? hintText;
  final int? minLines;
  final TextInputType textInputType;
  final String? Function(String?)? validator;
  final void Function(String?)? onChanged;
  final String? initialValue;
  final TextEditingController? controller;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? hintWidget;
  final bool enabled;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.textInputType == TextInputType.visiblePassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      initialValue: widget.initialValue,
      obscureText: _isObscured,
      inputFormatters: widget.inputFormatters,
      onChanged: widget.onChanged,
      cursorColor: AppColors.teal,
      enabled: widget.enabled,
      maxLines: widget.maxLines ?? 1,
      minLines: widget.minLines ?? 1,
      keyboardType: widget.textInputType,
      textAlign: TextAlign.start,
      style: AppTextStyles.font16BlackBold,
      validator: widget.validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return S.of(context).requiredField;
            }
            return null;
          },
      decoration: InputDecoration(
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.red, width: 1),
        ),
        errorStyle: AppTextStyles.font14BlackRegular.copyWith(
          color: AppColors.red,
          height: 1.2,
        ),
        errorMaxLines: 3,
        labelText: widget.labelText,
        hintText: widget.hintText,
        labelStyle: AppTextStyles.font16BlackBold.copyWith(
          color: AppColors.grey,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: AppTextStyles.font14WhiteRegular.copyWith(color: AppColors.grey),
        filled: true,
        fillColor: widget.enabled ? AppColors.white : AppColors.grey.withAlpha((0.1 * 255).toInt()),
        border: _buildBorder(),
        enabledBorder: _buildBorder(),
        focusedBorder: _buildBorder(focused: true),
        disabledBorder: _buildBorder(),
        prefixIcon: _buildPrefixIcon(),
        suffixIcon: _buildSuffixIcon(),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
    );
  }

  Widget? _buildPrefixIcon() {
    if (widget.icon != null) {
      return Icon(widget.icon, color: AppColors.grey, size: 20);
    } else if (widget.textInputType == TextInputType.emailAddress) {
      return const Icon(Icons.email_outlined, color: AppColors.grey, size: 20);
    } else if (widget.textInputType == TextInputType.visiblePassword) {
      return const Icon(Icons.lock_outline, color: AppColors.grey, size: 20);
    } else if (widget.textInputType == TextInputType.name) {
      return const Icon(Icons.person_outline, color: AppColors.grey, size: 20);
    } else if (widget.textInputType == TextInputType.phone) {
      return const Icon(Icons.phone_outlined, color: AppColors.grey, size: 20);
    }
    return null;
  }

  Widget? _buildSuffixIcon() {
    if (widget.textInputType == TextInputType.visiblePassword) {
      return GestureDetector(
        onTap: () {
          setState(() {
            _isObscured = !_isObscured;
          });
        },
        child: Icon(
          _isObscured ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          color: AppColors.grey,
          size: 20,
        ),
      );
    }
    return widget.suffixIcon;
  }

  OutlineInputBorder _buildBorder({bool focused = false}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: focused ? AppColors.teal : AppColors.grey.withAlpha((0.5 * 255).toInt()),
        width: focused ? 1.5 : 1,
      ),
    );
  }
}


