import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/generated/assets.dart';

class CustomDropDownMenu extends StatelessWidget {
  const CustomDropDownMenu({
    this.dropdownMenuEntries,
    this.hintText,
    this.showTrailingIcon = true,
    this.enabled = true,
    this.onSelected,
    super.key,
  });

  final List<DropdownMenuEntry<String>>? dropdownMenuEntries;
  final String? hintText;
  final bool? showTrailingIcon;
  final bool? enabled;
  final Function(String?)? onSelected;

  @override
  Widget build(BuildContext context) {
    return DropdownMenu<String>(
      enabled: enabled ?? true,
      showTrailingIcon: showTrailingIcon ?? true,
      hintText: hintText,
      trailingIcon: SvgPicture.asset(
        Assets.svgsArrowDown,
      ),
      selectedTrailingIcon: SvgPicture.asset(
        Assets.svgsArrowDown,
      ),
      dropdownMenuEntries: dropdownMenuEntries ?? [],
      onSelected: onSelected,
      expandedInsets: EdgeInsets.zero,
    );
  }
}
