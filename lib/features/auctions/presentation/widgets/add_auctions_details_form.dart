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
  final _endDateController = TextEditingController();
  final _endTimeController = TextEditingController();
  final _mileageController = TextEditingController();

  bool _agreeToTerms = false;
  List<File> _selectedImages = [];
  File? _selectedVideo;
  double? _locationLat;
  double? _locationLong;
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  DateTime _selectedEndDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedEndTime = TimeOfDay.now();

  // Vehicle-specific fields (Cars category id=4)
  String? _selectedFuelType;
  String? _selectedTransmission;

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
    _endDateController.dispose();
    _endTimeController.dispose();
    _mileageController.dispose();
    super.dispose();
  }

  void _initializeDateAndTime() {
    _dateController.text = DateFormat(
      'yyyy-MM-dd',
      'en_US',
    ).format(_selectedDate);
    _timeController.text = formatTimeOfDay(_selectedTime, use24Hour: true);

    // Do not prefill end date and end time text fields
    _endDateController.text = '';
    _endTimeController.text = '';

    // Update form data with initial values
    final formDataCubit = AuctionFormDataCubit.get(context);

    formDataCubit.updateStep2Data(
      date: _dateController.text,
      startTime: _timeController.text,
      endDate: null,
      endTime: null,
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
    if (formData.endDate != null && formData.endDate!.isNotEmpty) {
      _endDateController.text = formData.endDate!;
      try {
        _selectedEndDate = DateFormat('yyyy-MM-dd').parse(formData.endDate!);
      } catch (e) {
        // Keep default date
      }
    } else {
      _endDateController.text = '';
    }
    if (formData.endTime != null && formData.endTime!.isNotEmpty) {
      _endTimeController.text = formData.endTime!;
      try {
        final parts = formData.endTime!.split(':');
        if (parts.length == 2) {
          _selectedEndTime = TimeOfDay(
            hour: int.parse(parts[0]),
            minute: int.parse(parts[1]),
          );
        }
      } catch (e) {
        // Keep default time
      }
    } else {
      _endTimeController.text = '';
    }
    _agreeToTerms = formData.agreeToTerms;
    _selectedImages = List.from(formData.images);
    _selectedVideo = formData.video;
    // Vehicle-specific fields
    if (formData.mileage != null) {
      _mileageController.text = formData.mileage!;
    }
    _selectedFuelType = formData.fuelType;
    _selectedTransmission = formData.transmission;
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
        final formDataCubit = AuctionFormDataCubit.get(context);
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
          description: context.tr.failed_to_pick_video(e.toString()),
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
        // If end date is already selected and is now before start date, shift it to match or exceed
        if (_endDateController.text.isNotEmpty && _selectedEndDate.isBefore(picked)) {
          _selectedEndDate = picked.add(const Duration(days: 1));
          _endDateController.text = DateFormat(
            'yyyy-MM-dd',
            'en_US',
          ).format(_selectedEndDate);
        }
      });
      final formDataCubit = AuctionFormDataCubit.get(context);
      formDataCubit.updateStep2Data(
        date: _dateController.text,
        endDate: _endDateController.text.isNotEmpty ? _endDateController.text : null,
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

  Future<void> _pickEndDate() async {
    final now = DateTime.now();
    final firstDate = _selectedDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedEndDate.isBefore(firstDate)
          ? firstDate
          : _selectedEndDate,
      firstDate: firstDate,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedEndDate = picked;
        _endDateController.text = DateFormat(
          'yyyy-MM-dd',
          'en_US',
        ).format(picked);
      });
      final formDataCubit = AuctionFormDataCubit.get(context);
      formDataCubit.updateStep2Data(
        endDate: _endDateController.text,
      );
    }
  }

  Future<void> _pickEndTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedEndTime,
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedEndTime = picked;
        _endTimeController.text = formatTimeOfDay(picked, use24Hour: true);
      });
      final formDataCubit = AuctionFormDataCubit.get(context);
      formDataCubit.updateStep2Data(
        endTime: _endTimeController.text,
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
    final formDataCubit = AuctionFormDataCubit.get(context);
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

    // Ensure start_time and end_time are in HH:mm format (e.g., "08:00")
    final formattedStartTime = _formatTimeToHHmm(_timeController.text);
    final formattedEndTime = _formatTimeToHHmm(_endTimeController.text);

    final endDate = _endDateController.text;
    final endTime = formattedEndTime;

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
      mileage: _mileageController.text.trim().isNotEmpty ? _mileageController.text.trim() : null,
      fuelType: _selectedFuelType,
      transmission: _selectedTransmission,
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
      // Vehicle-specific fields (Cars category id=4)
      mileage: _mileageController.text.trim().isNotEmpty ? _mileageController.text.trim() : null,
      fuelType: _selectedFuelType,
      transmission: _selectedTransmission,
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
                  return context.tr.please_enter_price;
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
                  return context.tr.please_enter_minimum_increase;
                }
                return null;
              },
            ),
            hGap20,

            /// Date Fields (Start Date & End Date)
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: _pickDate,
                    child: AbsorbPointer(
                      child: CustomFormField(
                        hint: context.tr.auction_start_date,
                        controller: _dateController,
                        stream: const Stream.empty(),
                        onChanged: (value) {},
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return context.tr.please_select_start_date;
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                ),
                wGap15,
                Expanded(
                  child: GestureDetector(
                    onTap: _pickEndDate,
                    child: AbsorbPointer(
                      child: CustomFormField(
                        hint: context.tr.auction_end_date,
                        controller: _endDateController,
                        stream: const Stream.empty(),
                        onChanged: (value) {},
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return context.tr.please_select_end_date;
                          }
                          try {
                            final startDate = DateFormat(
                              'yyyy-MM-dd',
                            ).parse(_dateController.text);
                            final endDate = DateFormat(
                              'yyyy-MM-dd',
                            ).parse(value);
                            if (endDate.isBefore(startDate)) {
                              return context.tr.end_date_greater_than_or_equal_to_start_date;
                            }
                          } catch (_) {}
                          return null;
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            hGap20,

            /// Time Fields (Start Time & End Time)
            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: _pickTime,
                    child: AbsorbPointer(
                      child: CustomFormField(
                        hint: context.tr.auction_start_time,
                        controller: _timeController,
                        stream: const Stream.empty(),
                        onChanged: (value) {},
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return context.tr.please_select_start_time;
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                ),
                wGap15,
                Expanded(
                  child: GestureDetector(
                    onTap: _pickEndTime,
                    child: AbsorbPointer(
                      child: CustomFormField(
                        hint: context.tr.auction_end_time,
                        controller: _endTimeController,
                        stream: const Stream.empty(),
                        onChanged: (value) {},
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return context.tr.please_select_end_time;
                          }
                          if (_dateController.text == _endDateController.text) {
                            try {
                              final startParts = _timeController.text.split(
                                ':',
                              );
                              final endParts = value.split(':');
                              if (startParts.length == 2 &&
                                  endParts.length == 2) {
                                final startMin =
                                    int.parse(startParts[0]) * 60 +
                                    int.parse(startParts[1]);
                                final endMin =
                                    int.parse(endParts[0]) * 60 +
                                    int.parse(endParts[1]);
                                if (endMin <= startMin) {
                                  return context.tr.end_time_must_be_after_start_time;
                                }
                              }
                            } catch (_) {}
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
            hGap20,

            /// Vehicle Details Section (only for Cars category id=4)
            BlocBuilder<AuctionFormDataCubit, AuctionFormData>(
              builder: (context, formData) {
                final isCarsCategory = formData.categoryId == 4;
                if (!isCarsCategory) return const SizedBox.shrink();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section header with icon
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 10.h,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.primaryBlue.withOpacity(0.12),
                            AppColors.primaryBlue.withOpacity(0.04),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: AppColors.primaryBlue.withOpacity(0.25),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(7.r),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue,
                              borderRadius: BorderRadius.circular(8.r),
                            ),
                            child: Icon(
                              Icons.directions_car_rounded,
                              color: Colors.white,
                              size: 18.sp,
                            ),
                          ),
                          wGap10,
                          Text(
                            context.tr.vehicle_details_section,
                            style: CustomTextStyle.kTextStyleF14.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ],
                      ),
                    ),
                    hGap16,

                    // Mileage field
                    CustomFormField(
                      hint: context.tr.mileage,
                      controller: _mileageController,
                      stream: const Stream.empty(),
                      keyboardType: TextInputType.number,
                      postIcon: Padding(
                        padding: EdgeInsets.all(12.r),
                        child: Icon(
                          Icons.speed_rounded,
                          color: AppColors.grey.shade400,
                          size: 20.sp,
                        ),
                      ),
                      onChanged: (value) {
                        final formDataCubit = AuctionFormDataCubit.get(context);
                        formDataCubit.updateStep2Data(
                          mileage: value.trim().isNotEmpty ? value.trim() : null,
                        );
                      },
                    ),
                    hGap16,

                    // Fuel Type dropdown
                    _VehicleDropdownField(
                      label: context.tr.fuel_type,
                      icon: Icons.local_gas_station_rounded,
                      selectedValue: _selectedFuelType,
                      entries: [
                        _VehicleOption(
                          value: 'gasoline',
                          label: context.tr.fuel_type_gasoline,
                          icon: Icons.local_gas_station,
                        ),
                        _VehicleOption(
                          value: 'diesel',
                          label: context.tr.fuel_type_diesel,
                          icon: Icons.local_gas_station,
                        ),
                        _VehicleOption(
                          value: 'electric',
                          label: context.tr.fuel_type_electric,
                          icon: Icons.electric_bolt_rounded,
                        ),
                        _VehicleOption(
                          value: 'hybrid',
                          label: context.tr.fuel_type_hybrid,
                          icon: Icons.eco_rounded,
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedFuelType = value;
                        });
                        final formDataCubit = AuctionFormDataCubit.get(context);
                        formDataCubit.updateStep2Data(fuelType: value);
                      },
                    ),
                    hGap16,

                    // Transmission dropdown
                    _VehicleDropdownField(
                      label: context.tr.transmission,
                      icon: Icons.settings_rounded,
                      selectedValue: _selectedTransmission,
                      entries: [
                        _VehicleOption(
                          value: 'automatic',
                          label: context.tr.transmission_automatic,
                          icon: Icons.tune_rounded,
                        ),
                        _VehicleOption(
                          value: 'manual',
                          label: context.tr.transmission_manual,
                          icon: Icons.handyman_rounded,
                        ),
                        _VehicleOption(
                          value: 'semi_automatic',
                          label: context.tr.transmission_semi_automatic,
                          icon: Icons.tune_rounded,
                        ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedTransmission = value;
                        });
                        final formDataCubit = AuctionFormDataCubit.get(context);
                        formDataCubit.updateStep2Data(transmission: value);
                      },
                    ),
                    hGap20,
                  ],
                );
              },
            ),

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

// ---------------------------------------------------------------------------
// Helper: Vehicle Option model
// ---------------------------------------------------------------------------
class _VehicleOption {
  const _VehicleOption({
    required this.value,
    required this.label,
    required this.icon,
  });
  final String value;
  final String label;
  final IconData icon;
}

// ---------------------------------------------------------------------------
// Helper: Custom chip-selector trigger field for vehicle fields
// ---------------------------------------------------------------------------
class _VehicleDropdownField extends StatelessWidget {
  const _VehicleDropdownField({
    required this.label,
    required this.icon,
    required this.entries,
    required this.selectedValue,
    required this.onChanged,
  });

  final String label;
  final IconData icon;
  final List<_VehicleOption> entries;
  final String? selectedValue;
  final ValueChanged<String?> onChanged;

  String? _labelFor(String? value) {
    if (value == null) return null;
    try {
      return entries.firstWhere((e) => e.value == value).label;
    } catch (_) {
      return value;
    }
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _VehiclePickerSheet(
        label: label,
        icon: icon,
        entries: entries,
        selectedValue: selectedValue,
        onSelected: (val) {
          Navigator.of(context).pop();
          onChanged(val);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasSelection = selectedValue != null;
    return GestureDetector(
      onTap: () => _showPicker(context),
      child: Container(
        height: 56.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: hasSelection
                ? AppColors.primaryBlue.withOpacity(0.6)
                : AppColors.grey.shade300,
            width: hasSelection ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20.sp,
              color: hasSelection ? AppColors.primaryBlue : AppColors.grey.shade400,
            ),
            wGap10,
            Expanded(
              child: Text(
                hasSelection ? _labelFor(selectedValue)! : label,
                style: CustomTextStyle.kTextStyleF13.copyWith(
                  color: hasSelection
                      ? AppColors.secondaryBlack
                      : AppColors.grey.shade400,
                  fontWeight:
                      hasSelection ? FontWeight.w500 : FontWeight.w400,
                ),
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 22.sp,
              color: AppColors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Helper: Bottom-sheet picker with animated chip options
// ---------------------------------------------------------------------------
class _VehiclePickerSheet extends StatelessWidget {
  const _VehiclePickerSheet({
    required this.label,
    required this.icon,
    required this.entries,
    required this.selectedValue,
    required this.onSelected,
  });

  final String label;
  final IconData icon;
  final List<_VehicleOption> entries;
  final String? selectedValue;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 32.h),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Drag handle
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColors.grey.shade300,
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          hGap16,
          // Title row
          Row(
            children: [
              Icon(icon, color: AppColors.primaryBlue, size: 20.sp),
              wGap10,
              Text(
                label,
                style: CustomTextStyle.kTextStyleF16.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          hGap20,
          // Chip options
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: entries.map((entry) {
              final isSelected = selectedValue == entry.value;
              return GestureDetector(
                onTap: () => onSelected(entry.value),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 10.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primaryBlue
                        : AppColors.primaryBlue.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(30.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryBlue
                          : AppColors.primaryBlue.withOpacity(0.2),
                      width: 1.5,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        entry.icon,
                        size: 16.sp,
                        color:
                            isSelected ? Colors.white : AppColors.primaryBlue,
                      ),
                      wGap8,
                      Text(
                        entry.label,
                        style: CustomTextStyle.kTextStyleF13.copyWith(
                          color: isSelected
                              ? Colors.white
                              : AppColors.primaryBlue,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          hGap16,
        ],
      ),
    );
  }
}
