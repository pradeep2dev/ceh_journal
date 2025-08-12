import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../view_model/provider/pdfview_provider.dart';

class PdfViewerScreen extends StatefulWidget {
  final String path;
  final String title;

  const PdfViewerScreen({
    super.key,
    required this.path,
    required this.title,
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  bool _isLoading = true;
  int _totalPages = 0;
  int _currentPage = 0;
  
  void verifyFileExists() {
    final file = File(widget.path);
    if (!file.existsSync()) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("PDF file not found")),
        );
        if (GoRouter.of(context).canPop()) {
          context.pop();
        } else {
          context.go('/bottomnavbar');
        }
      });
    }
  }


  @override
  void initState() {
    super.initState();
    verifyFileExists();
  }

  @override
  Widget build(BuildContext context) {
    final pdfProvider = Provider.of<PdfProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),),
        backgroundColor: const Color(0xff303030),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white,),
          onPressed: () {
            if (GoRouter.of(context).canPop()) {
              context.pop();
            } else {
              context.go('/bottomnavbar');
            }
          }
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.save_alt, color: Colors.white,),
            tooltip: 'Save PDF',
            onPressed: () {
              pdfProvider.savePdf(widget.path, widget.title, context);
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          PDFView(
            key: ValueKey(widget.path),
            filePath: widget.path,
            enableSwipe: true,
            swipeHorizontal: false,
            autoSpacing: true,
            pageFling: true,
            onRender: (pages) {
              setState(() {
                _isLoading = false;
                _totalPages = pages!;
              });
            },
            onError: (error) {
              setState(() {
                _isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Error: $error")),
              );
            },
            onPageChanged: (page, total) {
              setState(() {
                _currentPage = page!;
              });
            },
          ),
          if (_isLoading)
            const Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
      bottomNavigationBar: _isLoading ? null : Container(
        height: 40,
        color: Colors.grey[300],
        child: Center(
          child: Text(
            'Page ${_currentPage + 1} of $_totalPages',
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
