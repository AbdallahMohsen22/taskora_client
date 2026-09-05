import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/packages/presentation/views/payment_web_view.dart';
import 'package:taskora/features/wallet/presentation/cubits/balance_cubit.dart';
import 'package:taskora/features/wallet/presentation/cubits/balance_state.dart';
import 'package:taskora/features/wallet/presentation/cubits/charge_wallet_cubit.dart';
import 'package:taskora/features/wallet/presentation/cubits/charge_wallet_state.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class ChargeBalanceView extends StatefulWidget {
  const ChargeBalanceView({super.key});

  @override
  State<ChargeBalanceView> createState() => _ChargeBalanceViewState();
}

class _ChargeBalanceViewState extends State<ChargeBalanceView> {
  final TextEditingController _amountController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _autoValidate = false;
  late final BalanceCubit _balanceCubit;
  late final ChargeWalletCubit _chargeWalletCubit;

  @override
  void initState() {
    super.initState();
    _balanceCubit = di<BalanceCubit>();
    _chargeWalletCubit = di<ChargeWalletCubit>();
    // Balance is a shared singleton cubit, so a plain getMyBalance() would
    // skip the network call and show whatever was cached from a previous
    // screen. Force a refresh so this screen always reflects the current
    // balance, since it is where the user decides how much to charge.
    _balanceCubit.getMyBalance(forceRefresh: true);
  }

  @override
  void dispose() {
    _amountController.dispose();
    // BlocProvider.value does not auto-close the bloc it wraps (unlike
    // BlocProvider(create: ...)). ChargeWalletCubit is screen-scoped (a
    // `factory` registration, unlike the app-wide singleton BalanceCubit),
    // so it must be closed manually here.
    _chargeWalletCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _balanceCubit),
        BlocProvider.value(value: _chargeWalletCubit),
      ],
      child: BlocListener<ChargeWalletCubit, ChargeWalletState>(
        listener: (context, state) {
          if (state is ChargeWalletError) {
            context.defaultSnackBar(
              title: context.tr.error,
              description: state.message,
              type: ToastificationType.error,
            );
          } else if (state is ChargeWalletSuccess) {
            final paymentUrl = state.response.data?.paymentUrl;
            if (paymentUrl == null || paymentUrl.isEmpty) {
              context.defaultSnackBar(
                title: context.tr.error,
                description: 'Missing payment URL. Please try again.',
                type: ToastificationType.error,
              );
              return;
            }

            _amountController.clear();
            FocusScope.of(context).unfocus();

            final rootContext = context;
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => PaymentWebView(
                  paymentUrl: paymentUrl,
                  onPaymentSuccess: () {
                    Navigator.of(rootContext).pop();
                    rootContext.read<BalanceCubit>().refreshBalance();
                    rootContext.defaultSnackBar(
                      title: context.tr.success,
                      description: context.tr.operation_done_successfully,
                      type: ToastificationType.success,
                    );
                  },
                ),
              ),
            );

            context.read<ChargeWalletCubit>().reset();
          }
        },
        child: Scaffold(
          body: CustomScrollView(
            slivers: [
              CustomSliverAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 20.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.tr.wallet_balance,
                        style: CustomTextStyle.kTextStyleF20.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        context.tr.automaticPayment,
                        style: CustomTextStyle.kTextStyleF14.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      _BalanceCard(),
                      SizedBox(height: 24.h),
                      _buildAmountForm(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAmountForm(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: _autoValidate
          ? AutovalidateMode.always
          : AutovalidateMode.disabled,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr.balanceAmount,
            style: CustomTextStyle.kTextStyleF16.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 12.h),
          TextFormField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              hintText: context.tr.enterTheShippingBalanceAmount,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              prefixIcon: const Icon(Icons.monetization_on_outlined),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return context.tr.enterTheShippingBalanceAmount;
              }
              final parsed = int.tryParse(value);
              if (parsed == null || parsed <= 0) {
                return context.tr.enterTheShippingBalanceAmount;
              }
              return null;
            },
          ),
          SizedBox(height: 24.h),
          BlocBuilder<ChargeWalletCubit, ChargeWalletState>(
            builder: (context, state) {
              final isLoading = state is ChargeWalletLoading;
              return SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : () => _submit(context),
                  child: isLoading
                      ? SizedBox(
                          width: 18.w,
                          height: 18.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.white,
                          ),
                        )
                      : Text(context.tr.charge_wallet),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _submit(BuildContext context) {
    final formState = _formKey.currentState;
    if (formState == null) return;

    if (!formState.validate()) {
      setState(() {
        _autoValidate = true;
      });
      return;
    }

    final amount = int.tryParse(_amountController.text.trim()) ?? 0;
    context.read<ChargeWalletCubit>().chargeWallet(amount: amount);
  }
}

class _BalanceCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BalanceCubit, BalanceState>(
      builder: (context, state) {
        if (state is BalanceLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is BalanceError) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                state.message,
                style: CustomTextStyle.kTextStyleF14.copyWith(
                  color: AppColors.error,
                ),
              ),
              SizedBox(height: 8.h),
              TextButton(
                onPressed: () => context.read<BalanceCubit>().refreshBalance(),
                child: const Text('Retry'),
              ),
            ],
          );
        }

        if (state is BalanceSuccess) {
          final balanceValue = double.tryParse(state.balanceData.balance);
          final balanceText = balanceValue != null
              ? S.of(context).riyal(balanceValue)
              : state.balanceData.balance;
          final reservedValue = double.tryParse(
            state.balanceData.reservedBalance,
          );
          final reservedText = reservedValue != null
              ? S.of(context).riyal(reservedValue)
              : state.balanceData.reservedBalance;

          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.balance,
                  style: CustomTextStyle.kTextStyleF14.copyWith(
                    color: AppColors.white,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  balanceText,
                  style: CustomTextStyle.kTextStyleF28.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  '${S.of(context).amount_reserved}: $reservedText',
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.white.withOpacity(0.75),
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
