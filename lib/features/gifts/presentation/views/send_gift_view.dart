import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/gifts/data/models/get_all_gift_cards_response_model.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_request_model.dart';
import 'package:taskora/features/gifts/domain/services/gift_cards_service.dart';
import 'package:taskora/features/gifts/presentation/cubits/send_gift_cubit.dart';
import 'package:taskora/features/gifts/presentation/cubits/send_gift_state.dart';
import 'package:taskora/features/gifts/presentation/widgets/carousel_gifts_widget.dart';
import 'package:taskora/features/gifts/presentation/widgets/gift_card_dropdown.dart';
import 'package:taskora/features/gifts/presentation/widgets/payment_method_selector.dart';
import 'package:taskora/features/packages/presentation/views/payment_web_view.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class SendGiftView extends StatefulWidget {
  const SendGiftView({super.key});

  @override
  State<SendGiftView> createState() => _SendGiftViewState();
}

class _SendGiftViewState extends State<SendGiftView> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  final _messageController = TextEditingController();

  List<GiftCardData> _giftCards = [];
  GiftCardData? _selectedCard;
  String? _selectedPaymentMethod;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadGiftCards();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _amountController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _loadGiftCards() async {
    setState(() => _isLoading = true);
    try {
      final giftCardsService = di<GiftCardsService>();
      final cards = await giftCardsService.getGiftCardsList();
      setState(() {
        _giftCards = cards;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  // Validation functions
  String? _validateFirstName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.tr.giftFirstNameRequired;
    }
    if (value.trim().length < 2) {
      return context.tr.giftFirstNameMinLength;
    }
    return null;
  }

  String? _validateLastName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.tr.giftLastNameRequired;
    }
    if (value.trim().length < 2) {
      return context.tr.giftLastNameMinLength;
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.tr.giftPhoneNumberRequired;
    }
    // Basic phone validation - adjust regex as needed for your requirements
    final phoneRegex = RegExp(r'^[0-9]{9,15}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return context.tr.pleaseEnterAValidPhoneNumber;
    }
    return null;
  }

  String? _validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.tr.giftAmountRequired;
    }
    final amount = double.tryParse(value.trim());
    if (amount == null) {
      return context.tr.pleaseEnterAValidAmount;
    }
    if (amount <= 0) {
      return context.tr.amountMustBeGreaterThanZero;
    }
    if (amount < 10) {
      return context.tr.minimumGiftAmountIs10;
    }
    return null;
  }

  void _sendGift() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedCard == null) {
      context.defaultSnackBar(
        title: S.of(context).common_error,
        description: context.tr.pleaseSelectAGiftCard,
        type: ToastificationType.error,
      );
      return;
    }

    if (_selectedPaymentMethod == null) {
      context.defaultSnackBar(
        title: S.of(context).common_error,
        description: context.tr.pleaseSelectAPaymentMethod,
        type: ToastificationType.error,
      );
      return;
    }

    final request = SendGiftsRequestModel(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      phone: _phoneController.text.trim(),
      amount: num.parse(_amountController.text.trim()),
      cardId: _selectedCard!.id!,
      paymentMethod: _selectedPaymentMethod!,
      message: _messageController.text.trim().isEmpty
          ? null
          : _messageController.text.trim(),
    );

    context.read<SendGiftCubit>().sendGift(request);
  }

  void _clearForm() {
    _firstNameController.clear();
    _lastNameController.clear();
    _phoneController.clear();
    _amountController.clear();
    _messageController.clear();
    setState(() {
      _selectedCard = null;
      _selectedPaymentMethod = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SendGiftCubit, SendGiftState>(
      listener: (context, state) {
        if (state is SendGiftSuccess) {
          // The 'credit' payment method returns a payment_url that has to
          // be completed in Moyasar's hosted checkout before the gift is
          // actually paid for — 'wallet' has no url and is done immediately.
          final data = state.response.data;
          final paymentUrl = data is Map
              ? data['payment_url'] as String?
              : null;

          if (paymentUrl != null && paymentUrl.isNotEmpty) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => PaymentWebView(
                  paymentUrl: paymentUrl,
                  onPaymentSuccess: () {
                    Navigator.of(context).pop();
                    _clearForm();
                    context.defaultSnackBar(
                      title: S.of(context).common_success,
                      description: state.response.message,
                      type: ToastificationType.success,
                    );
                  },
                ),
              ),
            );
            return;
          }

          context.defaultSnackBar(
            title: S.of(context).common_success,
            description: state.response.message,
            type: ToastificationType.success,
          );
          _clearForm();
        } else if (state is SendGiftError) {
          context.defaultSnackBar(
            title: S.of(context).common_error,
            description: state.message,
            type: ToastificationType.error,
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              const CustomSliverAppBar(),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.p16.w),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.tr.send_gift,
                          style: CustomTextStyle.kTextStyleF16.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        hGap35,
                        Text(
                          context.tr.gift_details,
                          style: CustomTextStyle.kTextStyleF16.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        hGap35,
                        Row(
                          children: [
                            Expanded(
                              child: CustomFormField(
                                controller: _firstNameController,
                                stream: const Stream.empty(),
                                onChanged: (firstName) {},
                                label: context.tr.firstName,
                                preIcon: const Icon(Icons.person),
                                nextAction: TextInputAction.next,
                                validator: _validateFirstName,
                              ),
                            ),
                            wGap15,
                            Expanded(
                              child: CustomFormField(
                                controller: _lastNameController,
                                stream: const Stream.empty(),
                                onChanged: (lastName) {},
                                label: context.tr.lastName,
                                preIcon: const Icon(Icons.person),
                                nextAction: TextInputAction.next,
                                validator: _validateLastName,
                              ),
                            ),
                          ],
                        ),
                        hGap20,
                        CustomFormField(
                          controller: _phoneController,
                          stream: const Stream.empty(),
                          onChanged: (phone) {},
                          label:
                              context.tr.pleaseEnterYourPhoneNumberOfReceiver,
                          preIcon: CountryCodePicker(
                            headerTextStyle: CustomTextStyle.kTextStyleF20,
                            initialSelection: 'SA',
                            favorite: const ['966', 'SA'],
                            onChanged: (code) {},
                            onInit: (code) {},
                            textStyle: CustomTextStyle.kTextStyleF10,
                          ),
                          keyboardType: TextInputType.phone,
                          nextAction: TextInputAction.next,
                          validator: _validatePhone,
                        ),
                        hGap20,
                        CustomFormField(
                          controller: _amountController,
                          stream: const Stream.empty(),
                          onChanged: (giftValue) {},
                          label: context.tr.gift_value,
                          keyboardType: TextInputType.number,
                          nextAction: TextInputAction.next,
                          validator: _validateAmount,
                        ),
                        hGap20,
                        CustomFormField(
                          controller: _messageController,
                          stream: const Stream.empty(),
                          onChanged: (value) {},
                          label: context.tr.giftMessageOptional,
                          maxLines: 3,
                          keyboardType: TextInputType.multiline,
                          nextAction: TextInputAction.done,
                        ),
                        hGap20,
                        Text(
                          context.tr.selectGiftCard,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        hGap10,
                        if (_isLoading)
                          Container(
                            height: 50.h,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.grey.withValues(alpha: 0.3),
                              ),
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else
                          GiftCardDropdown(
                            giftCards: _giftCards,
                            selectedCard: _selectedCard,
                            onChanged: (card) {
                              setState(() => _selectedCard = card);
                            },
                            hintText: context.tr.chooseAGiftCard,
                          ),
                        hGap35,
                        Text(
                          context.tr.choose_payment_method,
                          style: CustomTextStyle.kTextStyleF14.copyWith(
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        hGap15,
                        PaymentMethodSelector(
                          selected: _selectedPaymentMethod,
                          onChanged: (method) {
                            setState(() => _selectedPaymentMethod = method);
                          },
                        ),
                        hGap35,
                        BlocBuilder<SendGiftCubit, SendGiftState>(
                          builder: (context, state) {
                            return SizedBox(
                              width: double.infinity,
                              height: 50.h,
                              child: ElevatedButton(
                                onPressed: state is SendGiftLoading
                                    ? null
                                    : _sendGift,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                                child: state is SendGiftLoading
                                    ? const CircularProgressIndicator(
                                        color: AppColors.white,
                                      )
                                    : Text(
                                        context.tr.send_gift,
                                        style: CustomTextStyle.kTextStyleF16
                                            .copyWith(
                                              color: AppColors.white,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                              ),
                            );
                          },
                        ),
                        hGap35,
                        const CarouselGiftsWidget(),
                        hGap35,
                      ],
                    ),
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
