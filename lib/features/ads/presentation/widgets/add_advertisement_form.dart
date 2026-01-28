import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/enums.dart';
import 'package:taskora/core/shared/widgets/custom_drop_down_menu.dart';
import 'package:taskora/core/shared/widgets/custom_form_field.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisement_form_data_cubit.dart';
import 'package:taskora/features/listings/presentation/widgets/listing_status_field.dart';
import 'package:taskora/features/ads/presentation/cubits/product_categories_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/product_categories_state.dart';
import 'package:taskora/generated/l10n.dart';

class AddAdvertisementForm extends StatefulWidget {
  const AddAdvertisementForm({super.key});

  @override
  State<AddAdvertisementForm> createState() => _AddAdvertisementFormState();
}

class _AddAdvertisementFormState extends State<AddAdvertisementForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _shortDescriptionController = TextEditingController();

  int? _selectedCategoryId;
  ListingStatus? _selectedStatus;

  @override
  void initState() {
    super.initState();
    _loadCategories();
    _loadFormData();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _shortDescriptionController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _loadFormData() {
    final formDataCubit = AdvertisementFormDataCubit.get(context);
    final formData = formDataCubit.state;
    if (formData.title != null) {
      _titleController.text = formData.title!;
    }
    if (formData.shortDescription != null) {
      _shortDescriptionController.text = formData.shortDescription!;
    }
    if (formData.description != null) {
      _descriptionController.text = formData.description!;
    }
    if (formData.categoryId != null) {
      _selectedCategoryId = formData.categoryId;
    }
    if (formData.status != null) {
      _selectedStatus = formData.status;
    }
  }

  Future<void> _loadCategories() async {
    final cubit = ProductCategoriesCubit.get(context);
    if (cubit.state is! ProductCategoriesLoaded) {
      await cubit.getProductCategories();
    }
  }

  void _onStatusChanged(ListingStatus? status) {
    setState(() {
      _selectedStatus = status;
    });
    final formDataCubit = AdvertisementFormDataCubit.get(context);
    formDataCubit.updateStep1Data(status: status);
  }

  void _onNext() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedCategoryId == null) {
      return;
    }

    // Save Step 1 data
    final formDataCubit = AdvertisementFormDataCubit.get(context);
    formDataCubit.updateStep1Data(
      categoryId: _selectedCategoryId,
      title: _titleController.text.trim(),
      shortDescription: _shortDescriptionController.text.trim(),
      description: _descriptionController.text.trim(),
      status: _selectedStatus,
    );

    // Navigate to Step 2
    context.pushNamed(Routes.addAdDetails);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Dropdown
          BlocBuilder<ProductCategoriesCubit, ProductCategoriesState>(
            builder: (context, state) {
              var entries = <DropdownMenuEntry<String>>[];
              if (state is ProductCategoriesLoaded) {
                entries = state.categories.map((category) {
                  final isArabic =
                      Localizations.localeOf(context).languageCode == 'ar';
                  final name = isArabic
                      ? (category.nameAr ?? category.nameEn ?? '')
                      : (category.nameEn ?? category.nameAr ?? '');
                  return DropdownMenuEntry<String>(
                    value: category.id.toString(),
                    label: name,
                  );
                }).toList();
              }

              return SizedBox(
                height: 60.h,
                child: CustomDropDownMenu(
                  dropdownMenuEntries: entries,
                  hintText: context.tr.choose_ad_category,
                  onSelected: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedCategoryId = int.tryParse(value);
                      });
                      final formDataCubit = AdvertisementFormDataCubit.get(
                        context,
                      );
                      formDataCubit.updateStep1Data(
                        categoryId: _selectedCategoryId,
                      );
                    }
                  },
                ),
              );
            },
          ),
          hGap20,

          /// Title
          CustomFormField(
            hint: context.tr.ad_title,
            controller: _titleController,
            stream: const Stream.empty(),
            onChanged: (value) {},
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a title';
              }
              return null;
            },
          ),
          hGap20,

          /// Short Description
          CustomFormField(
            hint: S.of(context).shortDescription,
            controller: _shortDescriptionController,
            stream: const Stream.empty(),
            maxLines: 2,
            onChanged: (value) {},
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a short description';
              }
              return null;
            },
          ),
          hGap20,

          /// Long Description
          CustomFormField(
            hint: context.tr.ad_description,
            controller: _descriptionController,
            stream: const Stream.empty(),
            maxLines: 4,
            onChanged: (value) {},
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter a description';
              }
              return null;
            },
          ),
          hGap20,

          /// Status Field
          StatusField(
            onStatusChanged: _onStatusChanged,
          ),
          hGap35,

          /// Next Button
          ElevatedButton(
            onPressed: _onNext,
            child: Text(context.tr.next),
          ),
          hGap30,
        ],
      ),
    );
  }
}
