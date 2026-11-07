import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/features/auth/register/presentation/cubits/register_cubit.dart';
import 'package:taskora/features/auth/register/presentation/cubits/register_state.dart';
import 'package:taskora/features/auth/register/presentation/widget/register_form.dart';
import 'package:taskora/features/auth/register/presentation/widget/terms_conditions_policy_row.dart';
import 'package:taskora/features/auth/shared/widgets/auth_layout.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  String _firstName = '';
  String _lastName = '';
  String _email = '';
  String _phone = '';
  String _password = '';
  bool _isFormValid = false;
  bool _isTermsAccepted = false;

  void _onTermsAccepted(bool isAccepted) {
    setState(() {
      _isTermsAccepted = isAccepted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<RegisterCubit>(),
      child: BlocConsumer<RegisterCubit, RegisterState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (message) {
              context
                ..defaultSnackBar(
                  title: S.of(context).common_success,
                  description: context.localizeBackendMessage(message),
                  type: ToastificationType.success,
                )
                ..pushNamed(Routes.verifyAccount, arguments: _email);
            },
            error: (message) {
              context.defaultSnackBar(
                title: S.of(context).common_error,
                description: context.localizeBackendMessage(message),
                type: ToastificationType.error,
              );
            },
          );
        },
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loading: () => true,
            orElse: () => false,
          );

          return AuthScaffold(
            children: [
              hGap20,
              AuthHeader(
                title: context.tr.registerWelcomeTitle,
                subtitle: context.tr.registerWelcomeSubtitle,
              ),
              hGap25,
              AuthCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    RegisterForm(
                      onFormChanged:
                          ({
                            required String firstName,
                            required String lastName,
                            required String email,
                            required String phone,
                            required String password,
                            required bool isValid,
                          }) {
                            setState(() {
                              _firstName = firstName;
                              _lastName = lastName;
                              _email = email;
                              _phone = phone;
                              _password = password;
                              _isFormValid = isValid;
                            });
                          },
                    ),
                    hGap10,
                    TermsConditionsPolicyRow(
                      onTermsAccepted: _onTermsAccepted,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              hGap25,
              AuthSubmitButton(
                label: context.tr.common_next,
                isActive: _isFormValid && _isTermsAccepted,
                isLoading: isLoading,
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  context.read<RegisterCubit>().register(
                    firstName: _firstName,
                    lastName: _lastName,
                    email: _email,
                    phone: _phone,
                    password: _password,
                  );
                },
              ),
              hGap10,
              AuthFooterPrompt(
                text: context.tr.alreadyHaveAccount,
                actionLabel: context.tr.signIn,
                onTap: () => context.pushNamed(Routes.login),
              ),
            ],
          );
        },
      ),
    );
  }
}
