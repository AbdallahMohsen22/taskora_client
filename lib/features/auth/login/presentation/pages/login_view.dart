import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/features/auth/login/presentation/cubits/login_cubit.dart';
import 'package:taskora/features/auth/login/presentation/cubits/login_state.dart';
import 'package:taskora/features/auth/login/presentation/widget/login_form.dart';
import 'package:taskora/features/auth/shared/widgets/auth_layout.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  String _email = '';
  String _phone = '';
  LoginMethod _loginMethod = LoginMethod.email;
  bool _isFormValid = false;

  String get _loginIdentifier =>
      _loginMethod == LoginMethod.email ? _email : _phone;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di<LoginCubit>(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (message) {
              /*context
                ..defaultSnackBar(
                  title: S.of(context).common_success,
                  description: context.localizeBackendMessage(message),
                  type: ToastificationType.success,
                )*/
              context.pushNamed(
                Routes.verifyAccount,
                arguments: {
                  'identifier': _loginIdentifier,
                  'type': _loginMethod.name,
                },
              );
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
              hGap30,
              AuthHeader(
                title: context.tr.loginWelcomeTitle,
                subtitle: context.tr.loginWelcomeSubtitle,
              ),
              hGap30,
              AuthCard(
                child: LoginForm(
                  onFormChanged:
                      ({
                        required LoginMethod method,
                        required String email,
                        required String phone,
                        required bool isValid,
                      }) {
                        setState(() {
                          _loginMethod = method;
                          _email = email;
                          _phone = phone;
                          _isFormValid = isValid;
                        });
                      },
                ),
              ),
              const Spacer(),
              hGap25,
              AuthSubmitButton(
                label: context.tr.sendActivationCode,
                isActive: _isFormValid,
                isLoading: isLoading,
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  context.read<LoginCubit>().login(
                    email: _loginMethod == LoginMethod.email ? _email : null,
                    phoneNumber: _loginMethod == LoginMethod.phone
                        ? _phone
                        : null,
                  );
                },
              ),
              hGap10,
              AuthFooterPrompt(
                text: context.tr.noAccount,
                actionLabel: context.tr.createNewAccount,
                onTap: () => context.pushNamed(Routes.register),
              ),
            ],
          );
        },
      ),
    );
  }
}
