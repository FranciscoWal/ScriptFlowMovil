import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/constants.dart';
import '../models/document_model.dart';
import '../screens/document_viewer_screen.dart';

class DocumentCard extends StatelessWidget {
  final DocumentModel document;

  const DocumentCard({Key? key, required this.document}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: Constants.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Constants.cardBorderRadius),
      ),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(Constants.cardBorderRadius),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DocumentViewerScreen(document: document),
            ),
          );
        },
        child: ListTile(
          contentPadding: const EdgeInsets.all(16),
          leading: Icon(
            Icons.picture_as_pdf,
            color: Constants.accentColor,
            size: 40,
          ),
          title: Text(
            document.titulo,
            style: GoogleFonts.roboto(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Constants.textPrimary,
            ),
          ),
          subtitle: Text(
            document.fecha,
            style: GoogleFonts.roboto(
              fontSize: 14,
              color: Constants.textSecondary,
            ),
          ),
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: Constants.accentColor,
            size: 20,
          ),
        ),
      ),
    );
  }
}
