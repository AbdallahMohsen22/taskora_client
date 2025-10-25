import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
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

  List<GiftCardData> _giftCards = [];
  GiftCardData? _selectedCard;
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
      return 'First name is required';
    }
    if (value.trim().length < 2) {
      return 'First name must be at least 2 characters';
    }
    return null;
  }

  String? _validateLastName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Last name is required';
    }
    if (value.trim().length < 2) {
      return 'Last name must be at least 2 characters';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required';
    }
    // Basic phone validation - adjust regex as needed for your requirements
    final phoneRegex = RegExp(r'^[0-9]{9,15}$');
    if (!phoneRegex.hasMatch(value.trim())) {
      return 'Please enter a valid phone number';
    }
    return null;
  }

  String? _validateAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Gift amount is required';
    }
    final amount = double.tryParse(value.trim());
    if (amount == null) {
      return 'Please enter a valid amount';
    }
    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }
    if (amount < 10) {
      return 'Minimum gift amount is 10';
    }
    return null;
  }

  void _sendGift() {
    if (_formKey.currentState!.validate() && _selectedCard != null) {
      final request = SendGiftsRequestModel(
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        phone: _phoneController.text.trim(),
        amount: _amountController.text.trim(),
        cardId: _selectedCard!.id!,
      );

      context.read<SendGiftCubit>().sendGift(request);
    } else if (_selectedCard == null) {

      context.defaultSnackBar(
        title: S.of(context).common_error,
        description: 'Please select a gift card',
        type: ToastificationType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SendGiftCubit, SendGiftState>(
      listener: (context, state) {
        if (state is SendGiftSuccess) {

          context.defaultSnackBar(
            title: S.of(context).common_success,
            description: state.response.message,
            type: ToastificationType.success,
          );

          // Clear form after successful send
          _firstNameController.clear();
          _lastNameController.clear();
          _phoneController.clear();
          _amountController.clear();
          setState(() => _selectedCard = null);
        } else if (state is SendGiftError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.message),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              CustomSliverAppBar(
                locationFuture: LocationProvider.getLocation(),
              ),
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
                          label: context
                              .tr
                              .pleaseEnterYourMobileNumberToReceiveActivationCode,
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
                          nextAction: TextInputAction.done,
                          validator: _validateAmount,
                        ),
                        hGap20,
                        Text(
                          'Select Gift Card',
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
                            hintText: 'Choose a gift card',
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
                        const PaymentMethodSelector(),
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
                                        'Send Gift',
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
