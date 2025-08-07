import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/constants.dart';
import '../models/document_model.dart';
import '../services/api_service.dart';
import '../widgets/document_card.dart';

class DocumentListScreen extends StatefulWidget {
  const DocumentListScreen({Key? key}) : super(key: key);

  @override
  State<DocumentListScreen> createState() => _DocumentListScreenState();
}

class _DocumentListScreenState extends State<DocumentListScreen> {
  late Future<List<DocumentModel>> documents;

  @override
  void initState() {
    super.initState();
    documents = ApiService().fetchDocuments();
  }

  Future<void> _refreshDocuments() async {
    setState(() {
      documents = ApiService().fetchDocuments();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/logoSF.png', height: 160),
            const SizedBox(width: 25),
            Text(
              'Mis Documentos',
              style: GoogleFonts.roboto(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: Constants.primaryColor,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: _refreshDocuments,
        child: FutureBuilder<List<DocumentModel>>(
          future: documents,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Error: ${snapshot.error}',
                      style: GoogleFonts.roboto(
                        fontSize: 16,
                        color: Constants.textPrimary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _refreshDocuments,
                      child: Text('Reintentar', style: GoogleFonts.roboto()),
                    ),
                  ],
                ),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  'No hay documentos disponibles',
                  style: GoogleFonts.roboto(
                    fontSize: 16,
                    color: Constants.textPrimary,
                  ),
                ),
              );
            } else {
              final docs = snapshot.data!;
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  return DocumentCard(document: docs[index]);
                },
              );
            }
          },
        ),
      ),
    );
  }
}
