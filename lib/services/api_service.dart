import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/document_model.dart';
import '../core/constants.dart';

class ApiService {
  Future<List<DocumentModel>> fetchDocuments() async {
    try {
      final response = await http
          .get(Uri.parse(Constants.baseUrl))
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw Exception('Tiempo de espera agotado'),
          );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isEmpty) {
          throw Exception('No se encontraron documentos');
        }
        return data.map((json) => DocumentModel.fromJson(json)).toList();
      } else {
        throw Exception('Error al cargar documentos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }
}
