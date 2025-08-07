/// Modelo que representa un documento con sus metadatos y datos del archivo.
class DocumentModel {
  final String filename;
  final String origen;
  final String titulo;
  final String fecha;
  final String textoLimpio;
  final String idioma;
  final String data;
  final String length;
  final String uploadDate;

  DocumentModel({
    required this.filename,
    required this.origen,
    required this.titulo,
    required this.fecha,
    required this.textoLimpio,
    required this.idioma,
    required this.data,
    required this.length,
    required this.uploadDate,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      filename: json['filename'] ?? '',
      origen: json['metadata']['origen'] ?? '',
      titulo: json['metadata']['titulo'] ?? '',
      fecha: json['metadata']['fecha'] ?? '',
      textoLimpio: json['metadata']['texto_limpio'] ?? '',
      idioma: json['metadata']['idioma'] ?? '',
      data: json['data'] ?? '',
      length: json['length'].toString(),
      uploadDate: json['uploadDate'] ?? '',
    );
  }
}
