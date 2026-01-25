import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/extensions/date_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/service/location_service.dart';
import 'package:taskora/core/shared/widgets/checkbox_item.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/auctions/data/create_auction_request_model.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_form_data_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/create_auction_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/create_auction_state.dart';
import 'package:taskora/generated/assets.dart';
import 'package:toastification/toastification.dart';

class AddAuctionsDetailsForm extends StatefulWidget {
  const AddAuctionsDetailsForm({
    super.key,
  });

  @override
  State<AddAuctionsDetailsForm> createState() => _AddAuctionsDetailsFormState();
}

class _AddAuctionsDetailsFormState extends State<AddAuctionsDetailsForm> {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController();
  final _minimumIncreaseController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();

  bool _agreeToTerms = false;
  List<File> _selectedImages = [];
  File? _selectedVideo;
  double? _locationLat;
  double? _locationLong;
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = const TimeOfDay(hour: 8, minute: 0);

  final ImagePicker _imagePicker = ImagePicker();
  final LocationService _locationService = di<LocationService>();

  @override
  void initState() {
    super.initState();
    _loadFormData();
    _loadLocation();
    _initializeDateAndTime();
  }

  @override
  void dispose() {
    _priceController.dispose();
    _minimumIncreaseController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  void _initializeDateAndTime() {
    _dateController.text = DateFormat(
      'yyyy-MM-dd',
      'en_US',
    ).format(_selectedDate);
    _timeController.text = formatTimeOfDay(_selectedTime, use24Hour: true);
    // Update form data with initial values
    final formDataCubit = AuctionFormDataCubit.get(context);

    // Default end date is same as start date
    // Default end time is 2 hours after start time or end of day
    final defaultEndDate = _dateController.text;
    final defaultEndTime = '23:59';

    formDataCubit.updateStep2Data(
      date: _dateController.text,
      startTime: _timeController.text,
      endDate: defaultEndDate,
      endTime: defaultEndTime,
    );
  }

  void _loadFormData() {
    final formDataCubit = AuctionFormDataCubit.get(context);
    final formData = formDataCubit.state;
    if (formData.price != null) {
      _priceController.text = formData.price!;
    }
    if (formData.minimumIncrease != null) {
      _minimumIncreaseController.text = formData.minimumIncrease!;
    }
    if (formData.date != null) {
      _dateController.text = formData.date!;
      try {
        _selectedDate = DateFormat('yyyy-MM-dd').parse(formData.date!);
      } catch (e) {
        // Keep default date
      }
    }
    if (formData.startTime != null) {
      _timeController.text = formData.startTime!;
      try {
        final parts = formData.startTime!.split(':');
        if (parts.length == 2) {
          _selectedTime = TimeOfDay(
            hour: int.parse(parts[0]),
            minute: int.parse(parts[1]),
          );
        }
      } catch (e) {
        // Keep default time
      }
    }
    _agreeToTerms = formData.agreeToTerms;
    _selectedImages = List.from(formData.images);
    _selectedVideo = formData.video;
  }

  Future<void> _loadLocation() async {
    try {
      final locationData = await _locationService.getLocation();
      if (!mounted) return;
      setState(() {
        _locationLat = locationData.latitude;
        _locationLong = locationData.longitude;
      });
      // Update form data with location
      final formDataCubit = AuctionFormDataCubit.get(context);
      formDataCubit.updateStep2Data(
        locationLat: _locationLat,
        locationLong: _locationLong,
      );
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: 'Failed to get location: $e',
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
        final formDataCubit = AuctionFormDataCubit.get(context);
        formDataCubit.updateStep2Data(images: _selectedImages);
      }
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: 'Failed to pick images: $e',
          type: ToastificationType.error,
        );
      }
    }
  }

  Future<void> _pickVideo() async {
    try {
      final video = await _imagePicker.pickVideo(
        source: ImageSource.gallery,
      );

      if (video != null) {
        setState(() {
          _selectedVideo = File(video.path);
        });
        final formDataCubit = AuctionFormDataCubit.get(context);
        formDataCubit.updateStep2Data(video: _selectedVideo);
      }
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: 'Failed to pick video: $e',
          type: ToastificationType.error,
        );
      }
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('yyyy-MM-dd', 'en_US').format(picked);
      });
      final formDataCubit = AuctionFormDataCubit.get(context);
      formDataCubit.updateStep2Data(
        date: _dateController.text,
      );
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedTime = picked;
        // Ensure format is always HH:mm (e.g., "08:00")
        _timeController.text = formatTimeOfDay(picked, use24Hour: true);
      });
      final formDataCubit = AuctionFormDataCubit.get(context);
      formDataCubit.updateStep2Data(
        startTime: _timeController.text,
      );
    }
  }

  /// Ensures time string is in HH:mm format (e.g., "08:00")
  String _formatTimeToHHmm(String timeString) {
    try {
      // If already in HH:mm format, return as is
      final timeRegex = RegExp(r'^\d{2}:\d{2}$');
      if (timeRegex.hasMatch(timeString)) {
        return timeString;
      }

      // Try to parse and reformat
      final parts = timeString.split(':');
      if (parts.length == 2) {
        final hour = int.parse(parts[0]).toString().padLeft(2, '0');
        final minute = int.parse(parts[1]).toString().padLeft(2, '0');
        return '$hour:$minute';
      }

      // If parsing fails, use the selected time
      return formatTimeOfDay(_selectedTime, use24Hour: true);
    } catch (e) {
      // Fallback to current selected time formatted as HH:mm
      return formatTimeOfDay(_selectedTime, use24Hour: true);
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedImages.isEmpty) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: 'Please select at least one image',
        type: ToastificationType.error,
      );
      return;
    }

    if (!_agreeToTerms) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: 'Please agree to terms and conditions',
        type: ToastificationType.error,
      );
      return;
    }

    if (_locationLat == null || _locationLong == null) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: 'Please wait for location to load',
        type: ToastificationType.error,
      );
      return;
    }

    // Get Step 1 data from cubit
    final formDataCubit = AuctionFormDataCubit.get(context);
    final formData = formDataCubit.state;

    if (formData.categoryId == null ||
        formData.title == null ||
        formData.description == null) {
      context.defaultSnackBar(
        title: context.tr.error,
        description: 'Please complete step 1 first',
        type: ToastificationType.error,
      );
      return;
    }

    // Ensure start_time is in HH:mm format (e.g., "08:00")
    final formattedStartTime = _formatTimeToHHmm(_timeController.text);

    // For now, defaulting end_date to same as date and end_time to 23:59
    // In a real app, these should probably be selected by the user
    final endDate = _dateController.text;
    final endTime = '23:59';

    // Update Step 2 data
    formDataCubit.updateStep2Data(
      price: _priceController.text.trim(),
      locationLat: _locationLat,
      locationLong: _locationLong,
      date: _dateController.text,
      startTime: formattedStartTime,
      endDate: endDate,
      endTime: endTime,
      minimumIncrease: _minimumIncreaseController.text.trim(),
      images: _selectedImages,
      video: _selectedVideo,
      agreeToTerms: _agreeToTerms,
    );

    // Create request with all data
    final request = CreateAuctionRequestModel(
      categoryId: formData.categoryId!,
      title: formData.title!,
      price: _priceController.text.trim(),
      shortDescription: formData.shortDescription ?? '',
      description: formData.description!,
      locationLat: _locationLat!,
      locationLong: _locationLong!,
      date: _dateController.text,
      startTime: formattedStartTime,
      endDate: endDate,
      endTime: endTime,
      minimumIncrease: _minimumIncreaseController.text.trim(),
      videoPath: _selectedVideo,
      images: _selectedImages,
    );

    final cubit = CreateAuctionCubit.get(context);
    await cubit.createAuction(request);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateAuctionCubit, CreateAuctionState>(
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
            final formDataCubit = AuctionFormDataCubit.get(context);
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
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Price
            CustomFormField(
              postIcon: Padding(
                padding: EdgeInsets.all(12.r),
                child: SvgPicture.asset(
                  Assets.svgsCurrency,
                  colorFilter: ColorFilter.mode(
                    AppColors.grey.shade400,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              keyboardType: TextInputType.number,
              hint: context.tr.start_price,
              controller: _priceController,
              stream: const Stream.empty(),
              onChanged: (value) {},
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a price';
                }
                return null;
              },
            ),
            hGap20,

            /// Minimum Increase
            CustomFormField(
              postIcon: Padding(
                padding: EdgeInsets.all(12.r),
                child: SvgPicture.asset(
                  Assets.svgsCurrency,
                  colorFilter: ColorFilter.mode(
                    AppColors.grey.shade400,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              hint: context.tr.bid_increment,
              keyboardType: TextInputType.number,
              controller: _minimumIncreaseController,
              stream: const Stream.empty(),
              onChanged: (value) {},
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter minimum increase';
                }
                return null;
              },
            ),
            hGap20,

            /// Date
            GestureDetector(
              onTap: _pickDate,
              child: AbsorbPointer(
                child: CustomFormField(
                  hint: 'Date (YYYY-MM-DD)',
                  controller: _dateController,
                  stream: const Stream.empty(),
                  onChanged: (value) {},
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please select a date';
                    }
                    return null;
                  },
                ),
              ),
            ),
            hGap20,

            /// Start Time
            GestureDetector(
              onTap: _pickTime,
              child: AbsorbPointer(
                child: CustomFormField(
                  hint: 'Start Time (HH:mm)',
                  controller: _timeController,
                  stream: const Stream.empty(),
                  onChanged: (value) {},
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please select a start time';
                    }
                    return null;
                  },
                ),
              ),
            ),
            hGap20,

            /// Images Section
            Text(
              context.tr.auction_images,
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
                            final formDataCubit = AuctionFormDataCubit.get(
                              context,
                            );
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
            hGap20,

            /// Video Section
            // Text(
            //   context.tr.add_video,
            //   style: CustomTextStyle.kTextStyleF13.copyWith(
            //     fontWeight: FontWeight.w400,
            //     color: AppColors.grey.shade400,
            //   ),
            // ),
            // hGap15,
            // GestureDetector(
            //   onTap: _pickVideo,
            //   child: Container(
            //     height: 100.h,
            //     width: 100.w,
            //     decoration: BoxDecoration(
            //       color: _selectedVideo != null
            //           ? AppColors.grey.shade200
            //           : AppColors.primaryBlue,
            //       borderRadius: BorderRadius.circular(12.r),
            //     ),
            //     child: _selectedVideo != null
            //         ? Stack(
            //             children: [
            //               Center(
            //                 child: Icon(
            //                   Icons.videocam,
            //                   size: 40.sp,
            //                   color: AppColors.primaryBlue,
            //                 ),
            //               ),
            //               Positioned(
            //                 top: 5,
            //                 right: 5,
            //                 child: GestureDetector(
            //                   onTap: () {
            //                     setState(() {
            //                       _selectedVideo = null;
            //                     });
            //                     final formDataCubit = AuctionFormDataCubit.get(
            //                       context,
            //                     );
            //                     formDataCubit.updateStep2Data(video: null);
            //                   },
            //                   child: Container(
            //                     padding: EdgeInsets.all(4.r),
            //                     decoration: const BoxDecoration(
            //                       color: AppColors.error,
            //                       shape: BoxShape.circle,
            //                     ),
            //                     child: Icon(
            //                       Icons.close,
            //                       size: 16.sp,
            //                       color: AppColors.white,
            //                     ),
            //                   ),
            //                 ),
            //               ),
            //             ],
            //           )
            //         : const Center(
            //             child: Icon(
            //               Icons.add,
            //               color: AppColors.white,
            //             ),
            //           ),
            //   ),
            // ),
            // hGap25,

            /// Terms and Conditions
            CheckBoxItem(
              title:
                  '${context.tr.iAgreeToThe}\t${context.tr.terms_and_conditions}',
              onChanged: (value) {
                setState(() {
                  _agreeToTerms = value;
                });
                final formDataCubit = AuctionFormDataCubit.get(context);
                formDataCubit.updateStep2Data(agreeToTerms: value);
              },
            ),
            hGap30,

            /// Publish Button
            BlocBuilder<CreateAuctionCubit, CreateAuctionState>(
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
            hGap20,
          ],
        ),
      ),
    );
  }
}
