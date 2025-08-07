import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../core/constants.dart';
import '../models/document_model.dart';

class DocumentViewerScreen extends StatefulWidget {
  final DocumentModel document;

  const DocumentViewerScreen({Key? key, required this.document})
    : super(key: key);

  @override
  State<DocumentViewerScreen> createState() => _DocumentViewerScreenState();
}

class _DocumentViewerScreenState extends State<DocumentViewerScreen> {
  String? localPath;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadPdf();
  }

  Future<void> _loadPdf() async {
    try {
      final bytes = base64Decode(widget.document.data);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/${widget.document.filename}');
      await file.writeAsBytes(bytes, flush: true);
      setState(() {
        localPath = file.path;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error al cargar el PDF: $e')));
    }
  }

  Future<void> _downloadPdf() async {
    final status = await Permission.storage.request();

    if (status.isGranted) {
      try {
        final bytes = base64Decode(widget.document.data);
        final dir =
            await getApplicationDocumentsDirectory(); // Usar directorio de descargas
        final file = File('${dir.path}/${widget.document.filename}');
        await file.writeAsBytes(bytes, flush: true);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'PDF descargado en: ${file.path}',
              style: GoogleFonts.roboto(),
            ),
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al descargar el PDF: $e')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Permiso de almacenamiento denegado',
            style: GoogleFonts.roboto(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.document.titulo,
          style: GoogleFonts.roboto(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Constants.primaryColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: _downloadPdf,
            tooltip: 'Descargar PDF',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : localPath == null
          ? Center(
              child: Text(
                'No se pudo cargar el PDF',
                style: GoogleFonts.roboto(
                  fontSize: 16,
                  color: Constants.textPrimary,
                ),
              ),
            )
          : PDFView(
              filePath: localPath!,
              autoSpacing: true,
              pageFling: true,
              pageSnap: true,
              onError: (error) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Error en el visor de PDF: $error')),
                );
              },
            ),
    );
  }
}
