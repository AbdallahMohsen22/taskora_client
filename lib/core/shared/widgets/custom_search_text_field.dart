import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/utils/dimensions.dart';
import 'package:taskora/generated/assets.dart';

class CustomSearchTextField extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomSearchTextField({
    this.onChanged,
    this.controller,
    this.hintText,
    this.onClear,
    super.key,
  });

  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final String? hintText;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    final bool isInteractive = onChanged != null || controller != null;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Dimensions.p16),
      child: isInteractive
          ? TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                prefixIcon: Padding(
                  padding: EdgeInsets.all(12.r),
                  child: SvgPicture.asset(
                    Assets.svgsSearch,
                    height: 20.h,
                    width: 20.w,
                    colorFilter: ColorFilter.mode(
                      AppColors.grey.withValues(alpha: 0.7),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                hintText: hintText ?? context.tr.search,
                suffixIcon: controller != null
                    ? ValueListenableBuilder<TextEditingValue>(
                        valueListenable: controller!,
                        builder: (context, value, child) {
                          return value.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    controller!.clear();
                                    onChanged?.call('');
                                    onClear?.call();
                                  },
                                )
                              : const SizedBox.shrink();
                        },
                      )
                    : null,
              ),
            )
          : GestureDetector(
              onTap: () {
                context.pushNamed(Routes.search);
              },
              child: TextField(
                enabled: false,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  prefixIcon: Padding(
                    padding: EdgeInsets.all(12.r),
                    child: SvgPicture.asset(
                      Assets.svgsSearch,
                      height: 20.h,
                      width: 20.w,
                      colorFilter: ColorFilter.mode(
                        AppColors.grey.withValues(alpha: 0.7),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  hintText: hintText ?? context.tr.search,
                ),
              ),
            ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(40.h);
}
