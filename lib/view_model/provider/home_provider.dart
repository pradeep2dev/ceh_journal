import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomeProvider extends ChangeNotifier {

  late WebViewController _controller;
  WebViewController get controller => _controller;
  bool isLoading = true;

  bool isPageLoaded = false;
  void HomeController() {
    if(isPageLoaded) return;
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            debugPrint('Page loading: $url');
            isLoading = true;
            notifyListeners();
          },
          onPageFinished: (String url) {
            debugPrint('Page loaded: $url');
            isLoading = false;
            notifyListeners();
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('Web error: ${error.description}');
            isLoading = false;
            notifyListeners();
          },
        ),
      )
      ..loadRequest(Uri.parse("https://cehjournal.org"));
    isPageLoaded = true;
    notifyListeners();
  }

}
