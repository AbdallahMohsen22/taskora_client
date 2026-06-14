import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/service/location_service.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/checkbox_item.dart';
import 'package:taskora/core/shared/widgets/custom_drop_down_menu.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/ads/data/create_advertisement_request_model.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisement_form_data_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/create_advertisement_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/create_advertisement_state.dart';
import 'package:taskora/generated/assets.dart';
import 'package:toastification/toastification.dart';

class AdDetailsForm extends StatefulWidget {

  const AdDetailsForm({
    required this.purposeKey,
    super.key,
  });
  final String purposeKey;

  @override
  State<AdDetailsForm> createState() => _AdDetailsFormState();
}

class _AdDetailsFormState extends State<AdDetailsForm> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();

  String? _selectedPriceType1;
  String? _selectedPriceType2;
  bool _isFeatured = false;
  bool _agreeToTerms = false;
  List<File> _selectedImages = [];
  double? _locationLat;
  double? _locationLong;

  final ImagePicker _imagePicker = ImagePicker();
  final LocationService _locationService = di<LocationService>();

  @override
  void initState() {
    super.initState();
    _loadFormData();
    _loadLocation();
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  void _loadFormData() {
    final formDataCubit = AdvertisementFormDataCubit.get(context);
    final formData = formDataCubit.state;
    if (formData.price != null) {
      _priceController.text = formData.price!;
    }
    _isFeatured = formData.isFeatured;
    _agreeToTerms = formData.agreeToTerms;
    _selectedImages = List.from(formData.images);
    _selectedPriceType1 = formData.priceType1;
    _selectedPriceType2 = formData.priceType2;
  }

  Future<void> _loadLocation() async {
    try {
      final locationData = await _locationService.getLocation();
      setState(() {
        _locationLat = locationData.latitude;
        _locationLong = locationData.longitude;
      });
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: context.tr.failed_to_get_location(e.toString()),
          type: ToastificationType.error,
        );
      }
    }
  }

  Future<void> _pickImages() async {
    try {
      final images = await _imagePicker.pickMultiImage(
        imageQuality: 85,
      );

      if (images.isNotEmpty) {
        setState(() {
          _selectedImages = images.map((xFile) => File(xFile.path)).toList();
        });
        final formDataCubit = AdvertisementFormDataCubit.get(context);
        formDataCubit.updateStep2Data(images: _selectedImages);
      }
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: context.tr.failed_to_pick_images(e.toString()),
          type: ToastificationType.error,
        );
      }
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedImages.isEmpty) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.please_select_at_least_one_image,
        type: ToastificationType.error,
      );
      return;
    }

    if (!_agreeToTerms) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.please_agree_to_terms,
        type: ToastificationType.error,
      );
      return;
    }

    if (_locationLat == null || _locationLong == null) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.please_wait_for_location_to_load,
        type: ToastificationType.error,
      );
      return;
    }

    // Get Step 1 data from cubit
    final formDataCubit = AdvertisementFormDataCubit.get(context);
    final formData = formDataCubit.state;

    if (formData.categoryId == null ||
        formData.title == null ||
        formData.description == null) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: context.tr.please_complete_step1,
        type: ToastificationType.error,
      );
      return;
    }

    // Update Step 2 data
    formDataCubit.updateStep2Data(
      purpose: widget.purposeKey,
      price: _priceController.text.trim(),
      priceType1: _selectedPriceType1,
      priceType2: _selectedPriceType2,
      isFeatured: _isFeatured,
      images: _selectedImages,
      agreeToTerms: _agreeToTerms,
      locationLat: _locationLat,
      locationLong: _locationLong,
    );

    // Create request with all data
    final request = CreateAdvertisementRequestModel(
      categoryId: formData.categoryId!,
      title: formData.title!,
      price: _priceController.text.trim(),
      shortDescription: formData.shortDescription ?? '',
      description: formData.description!,
      locationLat: _locationLat!,
      locationLong: _locationLong!,
      isDistinct: formData.status == ListingStatus.new_ ? 1 : 0,
      videoPath: formData.video,
      images: _selectedImages,
    );

    final cubit = CreateAdvertisementCubit.get(context);
    await cubit.createAdvertisement(request);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateAdvertisementCubit, CreateAdvertisementState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          loading: () {},
          success: (message) {
            context.defaultSnackBar(
              title: context.tr.common_success,
              description: message,
              type: ToastificationType.success,
            );
            // Reset form data and navigate back
            final formDataCubit = AdvertisementFormDataCubit.get(context);
            formDataCubit.reset();
            context.pushNamedAndRemoveUntil(
              Routes.navBar,
              predicate: (route) => false,
            );
          },
          error: (message) {
            context.defaultSnackBar(
              title: context.tr.common_error,
              description: message,
              type: ToastificationType.error,
            );
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: Dimensions.p16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                hGap25,

                /// Price
                CustomFormField(
                  postIcon: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: SvgPicture.asset(
                      Assets.svgsCurrency,
                      height: 10.h,
                      width: 10.w,
                      colorFilter: ColorFilter.mode(
                        AppColors.grey.shade400,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  hint: context.tr.price,
                  controller: _priceController,
                  stream: const Stream.empty(),
                  onChanged: (value) {},
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return context.tr.please_enter_price;
                    }
                    return null;
                  },
                ),
                hGap25,

                // Price Type 1
                SizedBox(
                  height: 60.h,
                  child: CustomDropDownMenu(
                    dropdownMenuEntries:  [
                      DropdownMenuEntry(value: 'fixed', label: context.tr.fixed),
                      DropdownMenuEntry(
                        value: 'negotiable',
                        label: context.tr.negotiable,
                      ),
                    ],
                    hintText: context.tr.select_price_type,
                    onSelected: (value) {
                      setState(() {
                        _selectedPriceType1 = value;
                      });
                      final formDataCubit = AdvertisementFormDataCubit.get(
                        context,
                      );
                      formDataCubit.updateStep2Data(priceType1: value);
                    },
                  ),
                ),
                hGap25,

                // Featured Ad
                CheckBoxItem(
                  title: context.tr.make_featured_ad,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.primaryBlue,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _isFeatured = value;
                    });
                    final formDataCubit = AdvertisementFormDataCubit.get(
                      context,
                    );
                    formDataCubit.updateStep2Data(isFeatured: value);
                  },
                ),
                hGap8,
                Text(
                  context.tr.featured_ads_remaining,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey.shade300,
                  ),
                ),
                hGap8,
                Text(
                  context.tr.ad_more_attention,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w400,
                    color: AppColors.grey.shade300,
                  ),
                ),
                hGap25,

                // Images Section
                Text(
                  context.tr.ad_images,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                hGap15,
                SizedBox(
                  height: 80.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _selectedImages.length + 1,
                    separatorBuilder: (context, index) => wGap15,
                    itemBuilder: (context, index) {
                      if (index == _selectedImages.length) {
                        return GestureDetector(
                          onTap: _pickImages,
                          child: Container(
                            width: 70.w,
                            height: 70.h,
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: const Icon(Icons.add, color: Colors.white),
                          ),
                        );
                      }
                      return Stack(
                        children: [
                          Container(
                            width: 70.w,
                            height: 70.h,
                            decoration: BoxDecoration(
                              color: AppColors.grey.shade200,
                              borderRadius: BorderRadius.circular(12.r),
                              image: DecorationImage(
                                image: FileImage(_selectedImages[index]),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            top: -5,
                            right: -5,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedImages.removeAt(index);
                                });
                                final formDataCubit =
                                    AdvertisementFormDataCubit.get(context);
                                formDataCubit.updateStep2Data(
                                  images: _selectedImages,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.all(4.r),
                                decoration: const BoxDecoration(
                                  color: AppColors.error,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.close,
                                  size: 16.sp,
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                hGap15,
                Text(
                  context.tr.ad_image_conditions,
                  style: CustomTextStyle.kTextStyleF12.copyWith(
                    color: AppColors.grey.shade300,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                hGap25,

                // Terms and Conditions
                CheckBoxItem(
                  title:
                      '${context.tr.iAgreeToThe}\t${context.tr.terms_and_conditions}',
                  onChanged: (value) {
                    setState(() {
                      _agreeToTerms = value;
                    });
                    final formDataCubit = AdvertisementFormDataCubit.get(
                      context,
                    );
                    formDataCubit.updateStep2Data(agreeToTerms: value);
                  },
                ),
                hGap30,

                // Publish Button
                BlocBuilder<CreateAdvertisementCubit, CreateAdvertisementState>(
                  builder: (context, state) {
                    final isLoading = state.maybeWhen(
                      loading: () => true,
                      orElse: () => false,
                    );
                    return ElevatedButton(
                      onPressed: isLoading ? null : _submitForm,
                      child: isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(context.tr.publish),
                    );
                  },
                ),
                hGap30,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
