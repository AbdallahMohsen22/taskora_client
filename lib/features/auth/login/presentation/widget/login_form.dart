import 'dart:async';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/string_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';

enum LoginMethod { phone, email }

class LoginForm extends StatefulWidget {
  const LoginForm({
    required this.onFormChanged,
    super.key,
  });

  final Function({
    required LoginMethod method,
    required String email,
    required String phone,
    required bool isValid,
  })
  onFormChanged;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final StreamController<String?> _emailErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _phoneErrorController =
      StreamController<String?>.broadcast();

  String _selectedCountryCode = '+966';
  LoginMethod _selectedMethod = LoginMethod.phone;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_validateForm);
    _phoneController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _emailErrorController.close();
    _phoneErrorController.close();
    super.dispose();
  }

  void _validateForm() {
    final tr = context.tr;
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    var isValid = false;

    if (_selectedMethod == LoginMethod.email) {
      _setPhoneError(null);

      if (email.isEmpty) {
        _setEmailError(tr.pleaseEnterYourEmail);
      } else if (!email.isValidEmail()) {
        _setEmailError(tr.pleaseEnterAValidEmailAddress);
      } else {
        _setEmailError(null);
        isValid = true;
      }
    } else {
      _setEmailError(null);

      if (phone.isEmpty) {
        _setPhoneError(tr.pleaseEnterYourPhoneNumber);
      } else if (!phone.isValidPhone()) {
        _setPhoneError(tr.pleaseEnterAValidPhoneNumber);
      } else {
        _setPhoneError(null);
        isValid = true;
      }
    }

    widget.onFormChanged(
      method: _selectedMethod,
      email: email,
      phone: '$_selectedCountryCode$phone',
      isValid: isValid,
    );
  }

  void _setEmailError(String? error) {
    if (error == null) {
      _emailErrorController.add(null);
    } else {
      _emailErrorController.addError(error);
    }
  }

  void _setPhoneError(String? error) {
    if (error == null) {
      _phoneErrorController.add(null);
    } else {
      _phoneErrorController.addError(error);
    }
  }

  void _changeMethod(LoginMethod method) {
    if (_selectedMethod == method) return;

    setState(() {
      _selectedMethod = method;
    });
    _validateForm();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr.login,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: Dimensions.w700Bold,
          ),
        ),
        hGap35,
        _LoginMethodSelector(
          selectedMethod: _selectedMethod,
          onChanged: _changeMethod,
        ),
        hGap20,
        Text(
          _selectedMethod == LoginMethod.email
              ? context.tr.email
              : context.tr.phoneNumber,
          style: CustomTextStyle.kTextStyleF13.copyWith(
            fontWeight: Dimensions.w600SemiBold,
          ),
        ),
        hGap10,
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          child: _selectedMethod == LoginMethod.email
              ? CustomFormField(
                  key: const ValueKey('login_email_field'),
                  controller: _emailController,
                  stream: _emailErrorController.stream,
                  onChanged: (value) => _validateForm(),
                  label: context.tr.email,
                  preIcon: const Icon(Icons.mail_outline),
                  keyboardType: TextInputType.emailAddress,
                  nextAction: TextInputAction.done,
                )
              : CustomFormField(
                  key: const ValueKey('login_phone_field'),
                  controller: _phoneController,
                  stream: _phoneErrorController.stream,
                  onChanged: (value) => _validateForm(),
                  label: context
                      .tr
                      .pleaseEnterYourMobileNumberToReceiveActivationCode,
                  preIcon: const Icon(Icons.phone_android_outlined),
                  postIcon: CountryCodePicker(
                    headerTextStyle: CustomTextStyle.kTextStyleF20,
                    initialSelection: 'SA',
                    favorite: const ['966', 'SA'],
                    onChanged: (code) {
                      _selectedCountryCode = code.dialCode ?? '+966';
                      _validateForm();
                    },
                    onInit: (code) {
                      _selectedCountryCode = code?.dialCode ?? '+966';
                    },
                    textStyle: CustomTextStyle.kTextStyleF10,
                  ),
                  keyboardType: TextInputType.phone,
                  nextAction: TextInputAction.done,
                ),
        ),
      ],
    );
  }
}

class _LoginMethodSelector extends StatelessWidget {
  const _LoginMethodSelector({
    required this.selectedMethod,
    required this.onChanged,
  });

  final LoginMethod selectedMethod;
  final ValueChanged<LoginMethod> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.grey.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Row(
        children: [
          _LoginMethodOption(
            icon: Icons.phone_android_outlined,
            label: context.tr.phoneNumber,
            isSelected: selectedMethod == LoginMethod.phone,
            onTap: () => onChanged(LoginMethod.phone),
          ),
          _LoginMethodOption(
            icon: Icons.mail_outline,
            label: context.tr.email,
            isSelected: selectedMethod == LoginMethod.email,
            onTap: () => onChanged(LoginMethod.email),
          ),
        ],
      ),
    );
  }
}

class _LoginMethodOption extends StatelessWidget {
  const _LoginMethodOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foregroundColor = isSelected ? AppColors.white : AppColors.black;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            boxShadow: isSelected
                ? const [
                    BoxShadow(
                      color: AppColors.shadowColor,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: foregroundColor),
              wGap5,
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CustomTextStyle.kTextStyleF13.copyWith(
                    color: foregroundColor,
                    fontWeight: Dimensions.w600SemiBold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
