import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:lms_user_app/components/custom_app_bar.dart';
import 'package:lms_user_app/utils/html_type.dart';

class HtmlViewerScreen extends StatefulWidget {
  final HtmlType? htmlType;
   HtmlViewerScreen({super.key, @required this.htmlType});

  @override
  State<HtmlViewerScreen> createState() => _HtmlViewerScreenState();
}
   final GlobalKey webViewKey = GlobalKey();

class _HtmlViewerScreenState extends State<HtmlViewerScreen> {
  // late WebViewController _controller;
  // final InAppWebViewController inAppWebViewController = InAppWebViewController();
  InAppWebViewController? inAppWebViewController;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Enable hybrid composition for Android
    //!Previous
    // if (WebView.platform == SurfaceAndroidWebView()) {
    //   WebView.platform = SurfaceAndroidWebView();
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: widget.htmlType == HtmlType.termsAndConditions
            ? 'terms_and_conditions'.tr
            : widget.htmlType == HtmlType.aboutUs
                ? 'about_us'.tr
                : widget.htmlType == HtmlType.privacyPolicy
                    ? 'privacy_policy'.tr
                    : widget.htmlType == HtmlType.cancellationPolicy
                        ? 'cancellation_policy'.tr
                        : widget.htmlType == HtmlType.refundPolicy
                            ? 'refund_policy'.tr
                            : 'no_data_found'.tr,
      ),
      body:
          // Stack(
          //   children: [
          //     //!Previous
          //     WebView(
          //       initialUrl: 'https://spagreen.net/privacy-policy/',
          //       javascriptMode: JavascriptMode.unrestricted,
          //       onWebViewCreated: (WebViewController webViewController) {
          //         _controller = webViewController;
          //       },
          //       onPageStarted: (String url) {
          //         setState(() {
          //           _isLoading = true;
          //         });
          //         print('Page started loading: $url');
          //       },
          //       onPageFinished: (String url) {
          //         setState(() {
          //           _isLoading = false;
          //         });
          //         print('Page finished loading: $url');
          //       },
          //       onWebResourceError: (WebResourceError error) {
          //         print('''
          //         Page resource error:
          //         Code: ${error.errorCode}
          //         Description: ${error.description}
          //         ''');
          //         setState(() {
          //           _isLoading = false;
          //         });
          //       },
          //     ),
          //     if (_isLoading)
          //       Center(
          //         child: CircularProgressIndicator(),
          //       ),
          //   ],
          // ),
          Stack(
        children: [
          // WebView(
          //   initialUrl: 'https://spagreen.net/privacy-policy/',
          //   javascriptMode: JavascriptMode.unrestricted,
          //   onWebViewCreated: (WebViewController webViewController) {
          //     _controller = webViewController;
          //   },
          //   onPageStarted: (String url) {
          //     setState(() {
          //       _isLoading = true;
          //     });
          //   },
          //   onPageFinished: (String url) {
          //     setState(() {
          //       _isLoading = false;
          //     });
          //   },
          //   onWebResourceError: (WebResourceError error) {
          //     print('Page resource error: ${error.errorCode} - ${error.description}');
          //     setState(() {
          //       _isLoading = false;
          //     });
          //   },
          // ),
          //  WebView(
          //       initialUrl: 'https://spagreen.net/privacy-policy/',
          //       javascriptMode: JavascriptMode.unrestricted,
          //       onWebViewCreated: (WebViewController webViewController) {
          //         _controller = webViewController;
          //       },
          //       onPageStarted: (String url) {
          //         setState(() {
          //           _isLoading = true;
          //         });
          //       },
          //       onPageFinished: (String url) {
          //         setState(() {
          //           _isLoading = false;
          //         });
          //       },
          //       onWebResourceError: (WebResourceError error) {
          //         print('Page resource error: ${error.errorCode} - ${error.description}');
          //         setState(() {
          //           _isLoading = false;
          //         });
          //       },
          //     ),
          // WebViewWidget(
          //     controller: webViewController
          //       ..loadRequest(Uri.parse('https://spagreen.net/privacy-policy/')),
          //       ),

//          InAppWebView(
//         key: webViewKey,
//   initialUrlRequest: URLRequest(
//     url: WebUri("https://spagreen.net/privacy-policy/"),
//   ),
// ),
InAppWebView(
  key: webViewKey,
  initialUrlRequest:  URLRequest(
    url: WebUri("https://spagreen.net/privacy-policy/")),
  // initialUserScripts: UnmodifiableListView<UserScript>([]),
  // initialOptions: paymentController.options,
  // pullToRefreshController: paymentController.pullToRefreshController,
  onWebViewCreated: (controller) {
    // paymentController.webViewController = controller;
    inAppWebViewController = controller;
  },
  onLoadStart: (controller, url) {
    // print("Payment onLoadStart: $url");
    // if (url != null && url.path.contains('/complete-order')) {
    //   paymentController.isPaymentSuccessUpdate(true);
    // }
  },
  androidOnPermissionRequest: (controller, origin, resources) async {
    return PermissionRequestResponse(
      resources: resources,
      action: PermissionRequestResponseAction.GRANT,
    );
  },
  shouldOverrideUrlLoading: (controller, navigationAction) async {
    return NavigationActionPolicy.ALLOW;
  },
  onLoadStop: (controller, url) async {
    // print("Payment onLoadStop: $url");
    // if (url == paymentController.successUri()) {
    //   // Handle successful payment navigation
    // }
    // paymentController.isLoadingUpdate(false);
    // paymentController.pullToRefreshController.endRefreshing();

    // JavaScript to remove specific elements by ID
    // await paymentController.webViewController!
    //     .evaluateJavascript(source: "document.getElementById('order_btn').remove();")
        // .catchError((onError) => print('Error: $onError'));

    await inAppWebViewController!
        .evaluateJavascript(source: "document.getElementById('shipping_btn').remove();")
        .catchError((onError) => print('Error: $onError'));
  },
  onLoadError: (controller, url, code, message) {
  },
  onProgressChanged: (controller, progress) {
    // paymentController.progressUpdate(progress);
    // if (progress == 100) {
    //   paymentController.pullToRefreshController.endRefreshing();
    // }
  },
  onConsoleMessage: (controller, consoleMessage) {
    print("Console message: ${consoleMessage.message}");
  },
),


          // if (_isLoading) Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
