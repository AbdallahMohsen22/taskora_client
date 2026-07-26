import 'package:flutter/material.dart';

/// Translates the `message` / `errors` pair returned by the bidding and
/// buy-now endpoints into Arabic.
///
/// The API always answers in English, so anything shown to the user has to be
/// mapped here. When the locale is not Arabic — or when a message has no known
/// translation — the original text is returned untouched.
String localizeBidMessage(
  BuildContext context,
  String message,
  String? errors,
) {
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';
  if (!isArabic) {
    return errors != null ? '$message\n$errors' : message;
  }

  var localMessage = message;
  if (message.toLowerCase().contains('placing bid failed')) {
    localMessage = 'فشلت عملية المزايدة';
  } else if (message.toLowerCase().contains('placed successfully') ||
      message.toLowerCase().contains('success')) {
    localMessage = 'تمت المزايدة بنجاح';
  } else if (message.toLowerCase().contains('buying now failed')) {
    localMessage = 'فشلت عملية الشراء المباشر';
  }

  if (errors == null || errors.isEmpty) {
    return localMessage;
  }

  var localErrors = errors;
  final regex = RegExp(
    r'must be at least\s+(\d+(?:\.\d+)?)\s+higher than the current price\s*\(([\d.]+)\)',
    caseSensitive: false,
  );
  final match = regex.firstMatch(errors);
  if (match != null) {
    final increment = match.group(1);
    final currentPriceVal = match.group(2);
    localErrors =
        'يجب أن تكون المزايدة أعلى بـ $increment على الأقل من السعر الحالي ($currentPriceVal).';
  } else if (errors.toLowerCase().contains('insufficient balance') ||
      errors.toLowerCase().contains('not enough') ||
      errors.toLowerCase().contains('balance')) {
    localErrors = 'رصيد المحفظة غير كافٍ.';
  } else if (errors.toLowerCase().contains('own auction') ||
      errors.toLowerCase().contains('yourself')) {
    localErrors = 'لا يمكنك المزايدة على المزاد الخاص بك.';
  } else if (errors.toLowerCase().contains('ended') ||
      errors.toLowerCase().contains('finished')) {
    localErrors = 'لقد انتهى هذا المزاد بالفعل.';
  }

  return '$localMessage\n$localErrors';
}
