import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/features/booking/presentation/cubits/send_complaint_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/send_complaint_state.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';

class SendComplaintDialog extends StatefulWidget {
  const SendComplaintDialog({required this.orderId, super.key});

  final int orderId;

  @override
  State<SendComplaintDialog> createState() => _SendComplaintDialogState();
}

class _SendComplaintDialogState extends State<SendComplaintDialog> {
  static const _types = ['delay', 'quality', 'behavior', 'other'];

  final _descriptionController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  String _selectedType = _types.first;
  File? _selectedImage;

  String _typeLabel(String type) {
    switch (type) {
      case 'delay':
        return 'Delay';
      case 'quality':
        return 'Quality';
      case 'behavior':
        return 'Behavior';
      default:
        return 'Other';
    }
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      if (image != null) {
        setState(() => _selectedImage = File(image.path));
      }
    } catch (e) {
      if (mounted) {
        context.defaultSnackBar(
          title: context.tr.error,
          description: 'Failed to pick image: $e',
          type: ToastificationType.error,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = ScreenUtil().screenHeight;

    return BlocProvider(
      create: (context) => SendComplaintCubit(),
      child: BlocListener<SendComplaintCubit, SendComplaintState>(
        listener: (context, state) {
          if (state is SendComplaintSuccess) {
            Navigator.of(context).pop();
            context.defaultSnackBar(
              title: S.of(context).common_success,
              description:
                  state.response.message ?? 'Complaint submitted successfully',
              type: ToastificationType.success,
            );
          } else if (state is SendComplaintError) {
            context.defaultSnackBar(
              title: S.of(context).common_error,
              description: state.message,
              type: ToastificationType.error,
            );
          }
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Dialog(
              insetPadding: EdgeInsets.symmetric(
                horizontal: 10.w,
                vertical: screenHeight / 7,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Padding(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Send a Complaint',
                        style: CustomTextStyle.kTextStyleF16.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      hGap20,
                      Text(
                        'Type',
                        style: CustomTextStyle.kTextStyleF12.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      hGap10,
                      Wrap(
                        spacing: 8.w,
                        runSpacing: 8.h,
                        children: _types.map((type) {
                          final isSelected = type == _selectedType;
                          return ChoiceChip(
                            label: Text(_typeLabel(type)),
                            selected: isSelected,
                            selectedColor: AppColors.primaryBlue.withValues(
                              alpha: 0.15,
                            ),
                            labelStyle: CustomTextStyle.kTextStyleF12.copyWith(
                              color: isSelected
                                  ? AppColors.primaryBlue
                                  : AppColors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) {
                              setState(() => _selectedType = type);
                            },
                          );
                        }).toList(),
                      ),
                      hGap20,
                      CustomFormField(
                        hint: 'Describe the issue',
                        maxLines: 4,
                        keyboardType: TextInputType.multiline,
                        stream: const Stream.empty(),
                        controller: _descriptionController,
                        onChanged: (value) {},
                      ),
                      hGap15,
                      GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            vertical: 12.h,
                            horizontal: 12.w,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.grey.shade200),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.image_outlined,
                                size: 20.sp,
                                color: AppColors.grey,
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: Text(
                                  _selectedImage != null
                                      ? _selectedImage!.path.split('/').last
                                      : 'Attach a photo (optional)',
                                  style: CustomTextStyle.kTextStyleF12
                                      .copyWith(color: AppColors.grey),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (_selectedImage != null)
                                GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedImage = null),
                                  child: Icon(
                                    Icons.close,
                                    size: 18.sp,
                                    color: AppColors.grey,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      hGap25,
                      Row(
                        children: [
                          Expanded(
                            child: BlocBuilder<
                              SendComplaintCubit,
                              SendComplaintState
                            >(
                              builder: (context, state) {
                                final isLoading =
                                    state is SendComplaintLoading;
                                return ElevatedButton(
                                  onPressed: isLoading
                                      ? null
                                      : () {
                                          final description =
                                              _descriptionController.text
                                                  .trim();
                                          if (description.isEmpty) {
                                            context.defaultSnackBar(
                                              title: S
                                                  .of(context)
                                                  .common_error,
                                              description:
                                                  'Please describe the issue',
                                              type: ToastificationType.error,
                                            );
                                            return;
                                          }
                                          context
                                              .read<SendComplaintCubit>()
                                              .sendComplaint(
                                                orderId: widget.orderId,
                                                type: _selectedType,
                                                complaintDescription:
                                                    description,
                                                images: _selectedImage != null
                                                    ? [_selectedImage!]
                                                    : null,
                                              );
                                        },
                                  child: isLoading
                                      ? const CircularProgressIndicator()
                                      : Text(context.tr.submit),
                                );
                              },
                            ),
                          ),
                          wGap10,
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                side: BorderSide(
                                  color: AppColors.grey.shade200,
                                ),
                                backgroundColor: WidgetStateColor.resolveWith(
                                  (states) => AppColors.grey.shade50,
                                ),
                                foregroundColor: WidgetStateColor.resolveWith(
                                  (states) => AppColors.grey,
                                ),
                              ),
                              onPressed: () => Navigator.of(context).pop(),
                              child: Text(context.tr.cancel),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
