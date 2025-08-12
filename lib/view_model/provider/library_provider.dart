import 'dart:io';
import 'package:flutter/material.dart';

class PdfFile {
  final String name;
  final String path;

  PdfFile({required this.name, required this.path});
}

class LibraryProvider extends ChangeNotifier {
  final List<PdfFile> _pdfFiles = [];

  List<PdfFile> get pdfFiles => _pdfFiles;

  void addPdf(String name, String path) {

    // Check if PDF with same name already exists
    final existingIndex = _pdfFiles.indexWhere((pdf) => pdf.name == name);
    if (existingIndex >= 0) {
      // Replace the existing PDF with the new one
      _pdfFiles[existingIndex] = PdfFile(name: name, path: path);
    } else {
      // Add new PDF
      _pdfFiles.add(PdfFile(name: name, path: path));
    }
    notifyListeners();
  }

  void removePdf(PdfFile pdf) {
    _pdfFiles.remove(pdf);
    
    // Also delete the file from storage if it exists
    try {
      final file = File(pdf.path);
      if (file.existsSync()) {
        file.deleteSync();
        debugPrint("Deleted file: ${pdf.path}");
      }
    } catch (e) {
      debugPrint("Error deleting file: $e");
    }
    
    notifyListeners();
  }
  
  PdfFile? findPdfByName(String name) {
    try {
      return _pdfFiles.firstWhere((pdf) => pdf.name == name);
    } catch (e) {
      return null;
    }
  }
}
