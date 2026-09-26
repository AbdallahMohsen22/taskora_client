import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:taskora/core/extensions/context_extensions.dart';
import 'package:taskora/core/shared/widgets/gaps.dart';
import 'package:taskora/core/theme/app_colors.dart';
import 'package:taskora/core/theme/app_text_styles.dart';
import 'package:taskora/core/utils/logger.dart';
import 'package:taskora/generated/l10n.dart';
import 'package:toastification/toastification.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentWebView extends StatefulWidget {
  const PaymentWebView({
    required this.paymentUrl,
    this.onPaymentSuccess,
    super.key,
  });

  final String paymentUrl;
  final VoidCallback? onPaymentSuccess;

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasError = false;
  String? _errorMessage;
  int _retryCount = 0;
  static const int _maxRetries = 3;

  @override
  void initState() {
    super.initState();
    logI(
      'PaymentWebView: initState called with paymentUrl: ${widget.paymentUrl}',
    );
    _initializeWebView();
  }

  void _initializeWebView() {
    logI('PaymentWebView: Initializing WebView with URL: ${widget.paymentUrl}');

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      // Strips the "; wv)" marker Android's real WebView UA carries — some
      // payment gateways / card-issuer 3-D Secure (ACS) pages specifically
      // detect that marker and refuse to serve an in-app WebView at all.
      // The Chrome version here needs to stay a plausible, currently-live
      // one: Chrome auto-updates every few weeks, so a UA reporting a
      // years-old version (this used to say Chrome/91, from 2021) is an
      // obvious bot/fraud signal to a payment gateway's WAF and can get the
      // whole session connection-refused, which is what was happening here.
      ..setUserAgent(
        'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
      )
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            logI('PaymentWebView: Loading progress: $progress%');
          },
          onPageStarted: (String url) {
            logI('PaymentWebView: Page started loading: $url');
            setState(() {
              _isLoading = true;
              _hasError = false;
            });
          },
          onPageFinished: (String url) {
            logI('PaymentWebView: Page finished loading: $url');
            setState(() {
              _isLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            logE('PaymentWebView: Web resource error: ${error.description}');
            logE('PaymentWebView: Error code: ${error.errorCode}');
            logE('PaymentWebView: Error type: ${error.errorType}');

            // Don't show error immediately, wait a bit for potential recovery
            Future.delayed(const Duration(seconds: 2), () {
              if (mounted && _isLoading) {
                _handleWebViewError(error);
              }
            });
          },
          onNavigationRequest: (NavigationRequest request) {
            logI('PaymentWebView: Navigation request: ${request.url}');

            // Check for successful payment completion
            if (_isPaymentSuccessUrl(request.url)) {
              logI(
                'PaymentWebView: Payment success detected, calling callback',
              );
              widget.onPaymentSuccess?.call();
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      );

    try {
      final uri = Uri.parse(widget.paymentUrl);
      logI('PaymentWebView: Parsed URI: $uri');
      _controller.loadRequest(uri);
    } catch (e) {
      logE('PaymentWebView: Error parsing URL: $e');
      setState(() {
        _hasError = true;
        _isLoading = false;
        _errorMessage = 'Invalid URL: ${widget.paymentUrl}';
      });
    }
  }

  void _handleWebViewError(WebResourceError error) {
    if (_retryCount < _maxRetries) {
      logI('PaymentWebView: Retrying... (${_retryCount + 1}/$_maxRetries)');
      _retryCount++;

      setState(() {
        _isLoading = true;
        _hasError = false;
      });

      _controller.reload();
    } else {
      logE('PaymentWebView: Max retries reached, showing error');
      setState(() {
        _hasError = true;
        _isLoading = false;
        _errorMessage = 'Network error: ${error.description}';
      });
    }
  }

  bool _isPaymentSuccessUrl(String url) {
    // Check for common payment success indicators
    final successPatterns = [
      'success',
      'completed',
      'paid',
      'confirmation',
      'thank-you',
      'order-success',
      'payment-success',
    ];

    final urlLower = url.toLowerCase();
    return successPatterns.any(urlLower.contains);
  }

  Future<void> _openInExternalBrowser() async {
    try {
      logI(
        'PaymentWebView: Opening URL in external browser: ${widget.paymentUrl}',
      );

      final uri = Uri.parse(widget.paymentUrl);

      if (await canLaunchUrl(uri)) {
        final launched = await launchUrl(
          uri,
          mode: LaunchMode.externalApplication,
        );

        if (launched) {
          Navigator.of(context).pop();
        } else {
          _showErrorSnackBar('Unable to open payment page');
        }
      } else {
        _showErrorSnackBar('Cannot launch payment URL');
      }
    } catch (e) {
      logE('PaymentWebView: Error opening external browser: $e');
      _showErrorSnackBar('Error opening payment page: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.errorRed,
        action: SnackBarAction(
          label: 'Copy URL',
          textColor: AppColors.white,
          onPressed: () {
            Clipboard.setData(ClipboardData(text: widget.paymentUrl));
            context.defaultSnackBar(
              title: S.of(context).common_success,
              description: 'Payment URL copied to clipboard',
              type: ToastificationType.success,
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Transform.flip(
            flipX: Directionality.of(context) == TextDirection.ltr,
            child: SvgPicture.asset(
              'assets/svgs/navigate_back.svg',
              width: 45.w,
              height: 45.h,
            ),
          ),
        ),
        title: Text(
          context.tr.payment,
          style: CustomTextStyle.kTextStyleF16.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryBlue,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.refresh,
              color: AppColors.primaryBlue,
            ),
            onPressed: () {
              _controller.reload();
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          if (!_hasError)
            WebViewWidget(controller: _controller)
          else
            _buildErrorState(),
          if (_isLoading && !_hasError) _buildLoadingState(),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return ColoredBox(
      color: AppColors.white,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(
              color: AppColors.primaryBlue,
            ),
            hGap20,
            Text(
              'Loading payment page...',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.primaryBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64.r,
              color: AppColors.errorRed,
            ),
            hGap20,
            Text(
              'Payment Error',
              style: CustomTextStyle.kTextStyleF16.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primaryBlue,
              ),
              textAlign: TextAlign.center,
            ),
            hGap10,
            Text(
              _errorMessage ?? 'Unable to load payment page. Please try again.',
              style: CustomTextStyle.kTextStyleF14.copyWith(
                color: AppColors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            hGap30,
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _hasError = false;
                  _isLoading = true;
                  _retryCount = 0; // Reset retry count
                });
                _controller.reload();
              },
              child: const Text('Retry'),
            ),
            hGap15,
            ElevatedButton(
              onPressed: _openInExternalBrowser,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
              ),
              child: const Text('Open in Browser'),
            ),
            hGap15,
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.tr.cancel),
            ),
          ],
        ),
      ),
    );
  }
}
