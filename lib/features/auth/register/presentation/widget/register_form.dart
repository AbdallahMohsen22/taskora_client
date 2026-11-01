import 'dart:async';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/string_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';

enum _RegisterField { firstName, lastName, email, phone, password }

class RegisterForm extends StatefulWidget {
  const RegisterForm({
    required this.onFormChanged,
    super.key,
  });

  final Function({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String password,
    required bool isValid,
  })
  onFormChanged;

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final StreamController<String?> _firstNameErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _lastNameErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _emailErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _phoneErrorController =
      StreamController<String?>.broadcast();
  final StreamController<String?> _passwordErrorController =
      StreamController<String?>.broadcast();

  /// Fields the user has typed in; errors are only shown for these.
  final Set<_RegisterField> _touched = {};

  String _selectedCountryCode = '+966';
  bool _isPasswordHidden = true;

  /// Matches the API rule: password is required with at least 6 characters.
  static const _passwordMinLength = 6;

  @override
  void initState() {
    super.initState();
    _firstNameController.addListener(_validateForm);
    _lastNameController.addListener(_validateForm);
    _emailController.addListener(_validateForm);
    _phoneController.addListener(_validateForm);
    _passwordController.addListener(_validateForm);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _firstNameErrorController.close();
    _lastNameErrorController.close();
    _emailErrorController.close();
    _phoneErrorController.close();
    _passwordErrorController.close();
    super.dispose();
  }

  void _onFieldChanged(_RegisterField field) {
    _touched.add(field);
    _validateForm();
  }

  void _emitError(
    _RegisterField field,
    StreamController<String?> controller,
    String? error,
  ) {
    controller.add(_touched.contains(field) ? error : null);
  }

  void _validateForm() {
    final tr = context.tr;
    final firstName = _firstNameController.text.trim();
    final lastName = _lastNameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;

    final firstNameError = firstName.isEmpty
        ? tr.pleaseEnterYourFirstName
        : firstName.length < 2
        ? tr.giftFirstNameMinLength
        : null;
    final lastNameError = lastName.isEmpty
        ? tr.pleaseEnterYourLastName
        : lastName.length < 2
        ? tr.giftLastNameMinLength
        : null;
    final emailError = email.isEmpty
        ? tr.pleaseEnterYourEmail
        : !email.isValidEmail()
        ? tr.pleaseEnterAValidEmailAddress
        : null;
    final phoneError = phone.isEmpty
        ? tr.pleaseEnterYourPhoneNumber
        : !phone.isValidPhone()
        ? tr.pleaseEnterAValidPhoneNumber
        : null;
    final passwordError = password.isEmpty
        ? tr.pleaseEnterYourPassword
        : password.length < _passwordMinLength
        ? tr.passwordMinLength6
        : null;

    _emitError(
      _RegisterField.firstName,
      _firstNameErrorController,
      firstNameError,
    );
    _emitError(
      _RegisterField.lastName,
      _lastNameErrorController,
      lastNameError,
    );
    _emitError(_RegisterField.email, _emailErrorController, emailError);
    _emitError(_RegisterField.phone, _phoneErrorController, phoneError);
    _emitError(
      _RegisterField.password,
      _passwordErrorController,
      passwordError,
    );

    final isValid =
        firstNameError == null &&
        lastNameError == null &&
        emailError == null &&
        phoneError == null &&
        passwordError == null;

    widget.onFormChanged(
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: '$_selectedCountryCode$phone',
      password: password,
      isValid: isValid,
    );
  }

  /// Marks a field label as mandatory.
  String _required(String label) => '$label *';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CustomFormField(
                controller: _firstNameController,
                stream: _firstNameErrorController.stream,
                onChanged: (value) => _onFieldChanged(_RegisterField.firstName),
                label: _required(context.tr.firstName),
                preIcon: const Icon(Icons.person_outline_rounded),
                keyboardType: TextInputType.name,
                nextAction: TextInputAction.next,
              ),
            ),
            wGap10,
            Expanded(
              child: CustomFormField(
                controller: _lastNameController,
                stream: _lastNameErrorController.stream,
                onChanged: (value) => _onFieldChanged(_RegisterField.lastName),
                label: _required(context.tr.lastName),
                keyboardType: TextInputType.name,
                nextAction: TextInputAction.next,
              ),
            ),
          ],
        ),
        hGap15,
        CustomFormField(
          controller: _emailController,
          stream: _emailErrorController.stream,
          onChanged: (value) => _onFieldChanged(_RegisterField.email),
          label: _required(context.tr.email),
          hint: context.tr.emailHint,
          preIcon: const Icon(Icons.alternate_email_rounded),
          keyboardType: TextInputType.emailAddress,
          nextAction: TextInputAction.next,
        ),
        hGap15,
        CustomFormField(
          controller: _phoneController,
          stream: _phoneErrorController.stream,
          onChanged: (value) => _onFieldChanged(_RegisterField.phone),
          label: _required(context.tr.phoneNumber),
          hint: 'XXXXXXXXX',
          preIcon: const Icon(Icons.phone_iphone_rounded),
          postIcon: CountryCodePicker(
            initialSelection: 'SA',
            headerTextStyle: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.bold,
            ),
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
          nextAction: TextInputAction.next,
        ),
        hGap15,
        CustomFormField(
          controller: _passwordController,
          stream: _passwordErrorController.stream,
          onChanged: (value) => _onFieldChanged(_RegisterField.password),
          label: _required(context.tr.password),
          isPassword: _isPasswordHidden,
          preIcon: const Icon(Icons.lock_outline_rounded),
          postIcon: IconButton(
            onPressed: () {
              setState(() {
                _isPasswordHidden = !_isPasswordHidden;
              });
            },
            icon: Icon(
              _isPasswordHidden
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
            ),
          ),
          keyboardType: TextInputType.visiblePassword,
          nextAction: TextInputAction.done,
        ),
        hGap15,
        //const _WhatsappOtpHint(),
      ],
    );
  }
}

/// The registration OTP is delivered on WhatsApp to the phone number above.
class _WhatsappOtpHint extends StatelessWidget {
  const _WhatsappOtpHint();

  @override
  Widget build(BuildContext context) {
    const accent = AppColors.mediumGreen;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accent.withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          const FaIcon(FontAwesomeIcons.whatsapp, size: 16, color: accent),
          wGap10,
          Expanded(
            child: Text(
              context.tr.loginWithPhoneHelper,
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
