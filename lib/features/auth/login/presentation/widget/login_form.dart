import 'dart:async';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/string_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';

enum LoginMethod { email, phone }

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
  LoginMethod _selectedMethod = LoginMethod.email;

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

    FocusScope.of(context).unfocus();
    setState(() {
      _selectedMethod = method;
    });

    // Only show validation errors once the user has typed something.
    final hasInput = method == LoginMethod.email
        ? _emailController.text.isNotEmpty
        : _phoneController.text.isNotEmpty;
    if (hasInput) {
      _validateForm();
    } else {
      _setEmailError(null);
      _setPhoneError(null);
      widget.onFormChanged(
        method: method,
        email: _emailController.text.trim(),
        phone: '$_selectedCountryCode${_phoneController.text.trim()}',
        isValid: false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEmail = _selectedMethod == LoginMethod.email;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LoginMethodSelector(
          selectedMethod: _selectedMethod,
          onChanged: _changeMethod,
        ),
        hGap25,
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          switchInCurve: Curves.easeOut,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.08),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          ),
          child: isEmail
              ? CustomFormField(
                  key: const ValueKey('login_email_field'),
                  controller: _emailController,
                  stream: _emailErrorController.stream,
                  onChanged: (value) => _validateForm(),
                  label: context.tr.email,
                  hint: context.tr.emailHint,
                  preIcon: const Icon(Icons.alternate_email_rounded),
                  keyboardType: TextInputType.emailAddress,
                  nextAction: TextInputAction.done,
                )
              : CustomFormField(
                  key: const ValueKey('login_phone_field'),
                  controller: _phoneController,
                  stream: _phoneErrorController.stream,
                  onChanged: (value) => _validateForm(),
                  label: context.tr.phoneNumber,
                  hint: 'XXXXXXXXX',
                  preIcon: const Icon(Icons.phone_iphone_rounded),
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
        hGap15,
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _OtpChannelHint(
            key: ValueKey(_selectedMethod),
            method: _selectedMethod,
          ),
        ),
      ],
    );
  }
}

/// Tells the user where the verification code will be delivered.
class _OtpChannelHint extends StatelessWidget {
  const _OtpChannelHint({required this.method, super.key});

  final LoginMethod method;

  @override
  Widget build(BuildContext context) {
    final isEmail = method == LoginMethod.email;
    final accent = isEmail ? AppColors.primaryBlue : AppColors.mediumGreen;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          FaIcon(
            isEmail
                ? FontAwesomeIcons.envelopeOpenText
                : FontAwesomeIcons.whatsapp,
            size: 16,
            color: accent,
          ),
          wGap10,
          Expanded(
            child: Text(
              isEmail
                  ? context.tr.loginWithEmailHelper
                  : context.tr.loginWithPhoneHelper,
              style: CustomTextStyle.kTextStyleF12.copyWith(
                color: AppColors.darkCharcoal,
                fontWeight: Dimensions.w400Regular,
              ),
            ),
          ),
        ],
      ),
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
      height: 50.h,
      padding: EdgeInsets.all(6.h),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.textBlack6),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
        child: Stack(
          children: [
            // Sliding pill behind the selected option.
            AnimatedAlign(
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              alignment: selectedMethod == LoginMethod.email
                  ? AlignmentDirectional.centerStart
                  : AlignmentDirectional.centerEnd,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryBlue.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Row(
              children: [
                _LoginMethodOption(
                  icon: Icons.mail_outline_rounded,
                  label: context.tr.email,
                  isSelected: selectedMethod == LoginMethod.email,
                  onTap: () => onChanged(LoginMethod.email),
                ),
                _LoginMethodOption(
                  icon: Icons.phone_iphone_rounded,
                  label: context.tr.phoneNumber,
                  isSelected: selectedMethod == LoginMethod.phone,
                  onTap: () => onChanged(LoginMethod.phone),
                ),
              ],
            ),
          ],
        ),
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
    final foregroundColor = isSelected ? AppColors.white : AppColors.charcoal;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: foregroundColor),
              wGap5,
              Flexible(
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: CustomTextStyle.kTextStyleF13.copyWith(
                    color: foregroundColor,
                    fontWeight: Dimensions.w600SemiBold,
                  ),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
