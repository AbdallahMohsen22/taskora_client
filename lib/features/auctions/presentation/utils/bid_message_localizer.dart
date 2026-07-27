import 'package:flutter/material.dart';
import 'package:taskora/core/extensions/context_extensions.dart';

/// Translates the `message` / `errors` pair returned by the bidding and
/// buy-now endpoints.
///
/// The API always answers in English, so anything shown to the user has to be
/// mapped here. Messages that have a real translation key are localized in
/// every locale; the remaining bid messages only have Arabic copy, so in other
/// locales the server text is passed through unchanged.
String localizeBidMessage(
  BuildContext context,
  String message,
  String? errors,
) {
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';
  final lowerMessage = message.toLowerCase();

  final String localMessage;
  // Purchase outcomes are checked before the generic "success" test below —
  // "Auction Purchased Successfully" also contains "success" and would
  // otherwise be reported as a successful *bid*.
  if (lowerMessage.contains('purchased successfully')) {
    localMessage = context.tr.auction_purchased_successfully;
  } else if (lowerMessage.contains('purchase failed') ||
      lowerMessage.contains('buying now failed')) {
    localMessage = context.tr.purchase_failed;
  } else if (isArabic && lowerMessage.contains('placing bid failed')) {
    localMessage = 'فشلت عملية المزايدة';
  } else if (isArabic &&
      (lowerMessage.contains('placed successfully') ||
          lowerMessage.contains('success'))) {
    localMessage = 'تمت المزايدة بنجاح';
  } else {
    localMessage = message;
  }

  if (errors == null || errors.isEmpty) {
    return localMessage;
  }

  final lowerErrors = errors.toLowerCase();
  final String localErrors;
  if (lowerErrors.contains('already been purchased')) {
    localErrors = context.tr.auction_already_purchased;
  } else if (!isArabic) {
    localErrors = errors;
  } else {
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
    } else if (lowerErrors.contains('insufficient balance') ||
        lowerErrors.contains('not enough') ||
        lowerErrors.contains('balance')) {
      localErrors = 'رصيد المحفظة غير كافٍ.';
    } else if (lowerErrors.contains('own auction') ||
        lowerErrors.contains('yourself')) {
      localErrors = 'لا يمكنك المزايدة على المزاد الخاص بك.';
    } else if (lowerErrors.contains('ended') ||
        lowerErrors.contains('finished')) {
      localErrors = 'لقد انتهى هذا المزاد بالفعل.';
    } else {
      localErrors = errors;
    }
  }

  return '$localMessage\n$localErrors';
}
