import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/provider/library_provider.dart';
import '../view_model/provider/pdfview_provider.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pdfProvider = Provider.of<PdfProvider>(context, listen: false);


    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff303030),
        title: const Text(
          "Library",
          style: TextStyle(color: Colors.white,
          fontWeight: FontWeight.bold,
          ),

        ),
        centerTitle: true,
      ),
      body: Consumer<LibraryProvider>(
        builder: (context, provider, child) {
          if (provider.pdfFiles.isEmpty) {
            return const Center(child: Text("No PDFs downloaded",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),

            ));
          }
          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: provider.pdfFiles.length,
            itemBuilder: (context, index) {
              final pdf = provider.pdfFiles[index];

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 3,
                child: InkWell(
                  onTap: () {
                    pdfProvider.openPdfFromPath(pdf.path, pdf.name, context);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        const Icon(Icons.picture_as_pdf,
                            size: 40, color: Colors.red),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pdf.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                pdf.path,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            provider.removePdf(pdf);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
