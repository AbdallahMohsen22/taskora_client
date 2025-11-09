import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/helpers/location_provider.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/custom_sliver_app_bar.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/features/pages/data/models/send_message_request_body.dart';
import 'package:taskora/features/pages/presentation/cubits/contact_us_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/send_message_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/send_message_state.dart';
import 'package:taskora/generated/assets.dart';
import 'package:toastification/toastification.dart';

class TechnicalSupportView extends StatefulWidget {
  const TechnicalSupportView({super.key});

  @override
  State<TechnicalSupportView> createState() => _TechnicalSupportViewState();
}

class _TechnicalSupportViewState extends State<TechnicalSupportView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_formKey.currentState!.validate()) {
      final request = SendMessageRequestBody(
        name: _nameController.text.trim(),
        phone: _phoneController.text.trim(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
      );

      context.read<SendMessageCubit>().sendMessage(request);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SendMessageCubit, SendMessageState>(
      listener: (context, state) {
        if (state is SendMessageSuccess) {
          context.defaultSnackBar(
            title: context.tr.common_success,
            description: state.response.message,
            type: ToastificationType.success,
          );
          // Clear form after successful send
          _nameController.clear();
          _phoneController.clear();
          _titleController.clear();
          _descriptionController.clear();
        } else if (state is SendMessageError) {
          context.defaultSnackBar(
            title: context.tr.common_error,
            description: state.message,
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, sendMessageState) {
        final isLoading = sendMessageState is SendMessageLoading;

        return Scaffold(
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                CustomSliverAppBar(
                  locationFuture: LocationProvider.getLocation(),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.p16.w,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              context.tr.technical_support,
                              style: CustomTextStyle.kTextStyleF16.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryBlue,
                              ),
                            ),
                          ),
                          hGap35,
                          BlocBuilder<ContactUsCubit, ContactUsState>(
                            builder: (context, state) {
                              if (state is ContactUsLoading) {
                                return const Center(
                                  child: Padding(
                                    padding: EdgeInsets.all(20.0),
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              } else if (state is ContactUsLoaded) {
                                return Column(
                                  children: [
                                    // Phone
                                    if (state.contactUsData.phone != null)
                                      Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10.w,
                                              vertical: 10.h,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.primaryBlue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    5.r,
                                                  ),
                                            ),
                                            child: SvgPicture.asset(
                                              Assets.svgsPhone2,
                                              height: 16.h,
                                              width: 16.w,
                                            ),
                                          ),
                                          wGap15,
                                          Expanded(
                                            child: Text(
                                              state.contactUsData.phone!,
                                              style: CustomTextStyle
                                                  .kTextStyleF14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    if (state.contactUsData.phone != null)
                                      hGap15,
                                    // Email
                                    if (state.contactUsData.email != null)
                                      Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8.w,
                                              vertical: 10.h,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.primaryBlue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    5.r,
                                                  ),
                                            ),
                                            child: SvgPicture.asset(
                                              Assets.svgsMessage,
                                              height: 16.h,
                                              width: 16.w,
                                            ),
                                          ),
                                          wGap15,
                                          Expanded(
                                            child: Text(
                                              state.contactUsData.email!,
                                              style: CustomTextStyle
                                                  .kTextStyleF14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    if (state.contactUsData.email != null)
                                      hGap15,
                                    // Address
                                    if (state.contactUsData.address != null)
                                      Row(
                                        children: [
                                          Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 10.w,
                                              vertical: 10.h,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.primaryBlue,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    5.r,
                                                  ),
                                            ),
                                            child: SvgPicture.asset(
                                              Assets.svgsLocation,
                                              height: 16.h,
                                              width: 16.w,
                                            ),
                                          ),
                                          wGap15,
                                          Expanded(
                                            child: Text(
                                              state.contactUsData.address!,
                                              style: CustomTextStyle
                                                  .kTextStyleF14,
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                );
                              } else if (state is ContactUsError) {
                                return Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Text(
                                      'Error loading contact information',
                                      style: CustomTextStyle.kTextStyleF14
                                          .copyWith(
                                            color: Colors.red,
                                          ),
                                    ),
                                  ),
                                );
                              }
                              // Fallback to static data
                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.w,
                                          vertical: 10.h,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppColors.primaryBlue,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            5.r,
                                          ),
                                        ),
                                        child: SvgPicture.asset(
                                          Assets.svgsPhone2,
                                          height: 16.h,
                                          width: 16.w,
                                        ),
                                      ),
                                      wGap15,
                                      Text(
                                        '+966 55 768 6624',
                                        style: CustomTextStyle.kTextStyleF14,
                                      ),
                                    ],
                                  ),
                                  hGap15,
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8.w,
                                          vertical: 10.h,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppColors.primaryBlue,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            5.r,
                                          ),
                                        ),
                                        child: SvgPicture.asset(
                                          Assets.svgsMessage,
                                          height: 16.h,
                                          width: 16.w,
                                        ),
                                      ),
                                      wGap15,
                                      Text(
                                        'mohammed@gmail.com',
                                        style: CustomTextStyle.kTextStyleF14,
                                      ),
                                    ],
                                  ),
                                  hGap15,
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.w,
                                          vertical: 10.h,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppColors.primaryBlue,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            5.r,
                                          ),
                                        ),
                                        child: SvgPicture.asset(
                                          Assets.svgsLocation,
                                          height: 16.h,
                                          width: 16.w,
                                        ),
                                      ),
                                      wGap15,
                                      Text(
                                        'الرياض- الملز- - 12845- طريق صلاح الدين',
                                        style: CustomTextStyle.kTextStyleF14,
                                      ),
                                    ],
                                  ),
                                ],
                              );
                            },
                          ),
                          hGap35,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                context.tr.leave_your_message,
                                style: CustomTextStyle.kTextStyleF14.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primaryBlue,
                                ),
                              ),
                              wGap5,
                              SvgPicture.asset(
                                Assets.svgsPhone,
                              ),
                            ],
                          ),
                          hGap35,
                          CustomFormField(
                            stream: Stream.value(true),
                            controller: _nameController,
                            onChanged: (name) {},
                            label: context.tr.name,
                            keyboardType: TextInputType.name,
                            nextAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return '${context.tr.name} is required';
                              }
                              return null;
                            },
                          ),
                          hGap15,
                          CustomFormField(
                            stream: Stream.value(true),
                            controller: _phoneController,
                            onChanged: (phone) {},
                            label: context.tr.phoneNumber,
                            keyboardType: TextInputType.phone,
                            nextAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return '${context.tr.phoneNumber} is required';
                              }
                              return null;
                            },
                          ),
                          hGap15,
                          CustomFormField(
                            stream: Stream.value(true),
                            controller: _titleController,
                            onChanged: (title) {},
                            label: 'Title',
                            keyboardType: TextInputType.text,
                            nextAction: TextInputAction.next,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Title is required';
                              }
                              return null;
                            },
                          ),
                          hGap15,
                          CustomFormField(
                            stream: Stream.value(true),
                            controller: _descriptionController,
                            onChanged: (description) {},
                            label: context.tr.comment,
                            keyboardType: TextInputType.text,
                            maxLines: 4,
                            nextAction: TextInputAction.done,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return '${context.tr.comment} is required';
                              }
                              return null;
                            },
                          ),
                          hGap35,
                          ElevatedButton(
                            onPressed: isLoading ? null : _sendMessage,
                            child: isLoading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor:
                                          AlwaysStoppedAnimation<Color>(
                                            Colors.white,
                                          ),
                                    ),
                                  )
                                : Text(
                                    context.tr.send,
                                  ),
                          ),
                          hGap35,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
