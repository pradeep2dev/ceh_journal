import 'package:cehjournal/view_model/provider/pdfview_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'library_provider.dart';

class TopicProvider extends ChangeNotifier {
  bool isLoading = true;
  bool isPageLoaded = false;

  late WebViewController _controller;

  //access the private value of _controller
  WebViewController get controller => _controller;


  //topic webview function
  void topicController(BuildContext context) {
    if (isPageLoaded) return;

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onNavigationRequest: (NavigationRequest request) {
            print("URL requested 😂😂  : ${request.url}");
            if (request.url.toLowerCase().endsWith(".pdf")) {
              print('pdf url catched');
              Provider.of<PdfProvider>(context, listen: false)
                  .handlePdf(request.url, context);
              print('handle pdf called');
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
          onPageStarted: (_) {
            debugPrint('Page loading:');
            isLoading = true;
            notifyListeners();
          },
          onPageFinished: (_) {
            debugPrint('Page loaded: ');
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
      ..loadRequest(Uri.parse("https://cehjournal.org/collections"));

    isPageLoaded = true;

    notifyListeners();
  }
}
