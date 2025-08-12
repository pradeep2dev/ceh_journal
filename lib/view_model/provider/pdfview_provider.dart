import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'library_provider.dart';

class PdfProvider extends ChangeNotifier {

  bool isLoading = true;
  int totalPages = 0;
  int currentPage = 0;

  PDFViewController? controller;

  void setController(PDFViewController pdfController) {
    controller = pdfController;
  }

  void onRender(int? pages) {
    isLoading = false;
    totalPages = pages ?? 0;
    notifyListeners();
  }

  void onPageChanged(int? page, int? total) {
    currentPage = page ?? 0;
    notifyListeners();
  }

void onError() {
    isLoading = false;
    notifyListeners();
}

  void closePdf() {
    controller = null;
    isLoading = true;
    totalPages = 0;
    currentPage = 0;
    notifyListeners();
    print('close pdf 🤣${controller}');
  }


  Future<void> handlePdf(String url, BuildContext context) async {
    try {

      if (controller != null) {
        closePdf();
      }

      final dir = await getTemporaryDirectory();
      final fileName = url.split('/').last;

      final uniqueName = '${DateTime.now().millisecondsSinceEpoch}_$fileName';
      final filePath = "${dir.path}/$uniqueName";


      // Download the file
      await Dio().download(url, filePath);
      isLoading = false;
      notifyListeners();
      debugPrint("PDF downloaded: $filePath");

      // Save to Library
      Provider.of<LibraryProvider>(context, listen: false)
          .addPdf(fileName, filePath);
      isLoading = false;
      notifyListeners();
      debugPrint("PDF saved to Library: $filePath");

      //pass the argument
      GoRouter.of(context).pushNamed(

        'pdfview',
        extra: {
          'path': filePath,
          'title': fileName,
        },
      );
      isLoading = false;
      notifyListeners();
      debugPrint("PDF opened: $filePath");

    } catch (e) {
      debugPrint("PDF handling error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

 //open pdf
  void openPdfFromPath(String path, String name, BuildContext context) {
    GoRouter.of(context).pushNamed(
      'pdfview',
      extra: {
        'path': path,
        'title': name,
      },
    );
    isLoading = false;
    notifyListeners();
    debugPrint("PDF opened: $path");
  }

  // save pdf
  Future<void> savePdf(String sourcePath, String fileName, BuildContext context) async {
    try {
      final originalFile = File(sourcePath);

      // Get app's Documents directory
      final saveDir = await getApplicationDocumentsDirectory();
      final newFilePath = "${saveDir.path}/$fileName";

      // Copy the file
      await originalFile.copy(newFilePath);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("PDF saved to: $newFilePath")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error saving PDF: $e")),
      );
    }
  }



}
