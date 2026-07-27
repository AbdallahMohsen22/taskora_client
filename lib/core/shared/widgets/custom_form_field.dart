import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/theme/app_text_styles.dart';

class CustomFormField extends StatefulWidget {
  const CustomFormField({
    required this.stream,
    required this.onChanged,
    super.key,
    this.isPassword = false,
    this.keyboardType,
    this.nextAction,
    this.maxLength,
    this.maxLines = 1,
    this.initValue,
    this.preIcon,
    this.postIcon,
    this.label,
    this.hint,
    this.helperText,
    this.floatingLabel = false,
    this.formatters,
    this.contentPadding,
    this.controller,
    this.trailingButton,
    this.validator,
  });

  final Stream stream;
  final Function(String) onChanged;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? nextAction;
  final int? maxLength;
  final int? maxLines;
  final String? initValue;
  final Widget? preIcon;
  final Widget? postIcon;
  final String? label;
  final String? hint;
  final String? helperText;
  final bool floatingLabel;
  final List<TextInputFormatter>? formatters;
  final EdgeInsetsGeometry? contentPadding;
  final TextEditingController? controller;
  final Widget? trailingButton;
  final String? Function(String?)? validator;

  @override
  State<CustomFormField> createState() => _CustomFormFieldState();
}

class _CustomFormFieldState extends State<CustomFormField> {
  @override
  Widget build(BuildContext context) {
    final isActionField = widget.trailingButton != null;

    return StreamBuilder(
      stream: widget.stream,
      builder: (ctx, snapShot) {
        Widget textFormField = TextFormField(
          controller: widget.controller,
          onChanged: widget.onChanged,
          obscureText: widget.isPassword,
          obscuringCharacter: "*",
          keyboardType: isActionField
              ? TextInputType.multiline
              : widget.keyboardType,
          textInputAction: isActionField
              ? TextInputAction.newline
              : widget.nextAction,
          maxLength: widget.maxLength,
          maxLines: isActionField ? null : widget.maxLines,
          expands: isActionField,
          initialValue: widget.initValue,
          inputFormatters: widget.formatters,
          validator: widget.validator,
          style: CustomTextStyle.kTextStyleF16,
          textAlignVertical: isActionField ? TextAlignVertical.center : null,
          decoration: InputDecoration(
            alignLabelWithHint: true,
            contentPadding:
                widget.contentPadding ??
                (isActionField
                    ? EdgeInsetsDirectional.only(
                        start: 12.w,
                        end: 80.w,
                        top: 8.h,
                        bottom: 8.h,
                      )
                    : EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h)),
            prefixIcon: widget.preIcon,
            suffixIcon: widget.postIcon,
            counter: const Offstage(),
            labelText: widget.label,
            floatingLabelBehavior: widget.floatingLabel
                ? FloatingLabelBehavior.always
                : FloatingLabelBehavior.auto,
            helperText: widget.helperText,
            hintText: widget.hint,
            errorText: snapShot.hasError ? snapShot.error.toString() : null,
          ),
        );

        if (isActionField) {
          textFormField = SizedBox(
            height: 52.h,
            child: textFormField,
          );
        }

        return Stack(
          children: [
            textFormField,
            if (isActionField)
              Positioned(
                top: 0,
                bottom: 0,
                left: Directionality.of(context) == TextDirection.rtl
                    ? 8.w
                    : null,
                right: Directionality.of(context) == TextDirection.rtl
                    ? null
                    : 8.w,
                child: Center(
                  child: widget.trailingButton,
                ),
              ),
          ],
        );
      },
    );
  }
}
