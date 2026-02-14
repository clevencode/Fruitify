import 'dart:convert';
import 'package:http/http.dart' as http;

/// Serviço para buscar versículos na API bible.helloao.org (Free Use Bible API).
class BibleApiService {
  BibleApiService._();
  static final BibleApiService instance = BibleApiService._();

  static const String _baseUrl = 'https://bible.helloao.org/api';
  static const String _translation = 'BSB'; // Berean Standard Bible (English)

  /// Mapeia referência em português para código do livro na API.
  static const Map<String, String> _livros = {
    'João': 'JHN',
    '1 João': '1JN',
    'Salmos': 'PSA',
    'Neemias': 'NEH',
    'Filipenses': 'PHP',
    'Tiago': 'JAS',
    'Efésios': 'EPH',
    'Colossenses': 'COL',
    'Gálatas': 'GAL',
    'Marcos': 'MRK',
    'Hebreus': 'HEB',
    'Mateus': 'MAT',
    '1 Coríntios': '1CO',
    '2 Timóteo': '2TI',
    'Eclesiastes': 'ECC',
    '1 Tessalonicenses': '1TH',
  };

  /// Busca um versículo por referência (ex: "João 15:12").
  /// Retorna o texto ou null em caso de erro.
  Future<String?> buscarVersiculo(String referencia) async {
    try {
      final (bookCode, chapter, verse) = _parseReferencia(referencia);
      if (bookCode == null) return null;

      final url = '$_baseUrl/$_translation/$bookCode/$chapter.json';
      final response = await http.get(Uri.parse(url)).timeout(
        const Duration(seconds: 8),
        onTimeout: () => throw Exception('Timeout'),
      );

      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final content = data['chapter']?['content'] as List?;
      if (content == null) return null;

      for (final item in content) {
        if (item is Map &&
            item['type'] == 'verse' &&
            item['number'] == verse) {
          final textList = item['content'] as List?;
          if (textList == null || textList.isEmpty) return null;
          final parts = <String>[];
          for (final p in textList) {
            if (p is String) parts.add(p);
          }
          return parts.isEmpty ? null : parts.join(' ').trim();
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  (String?, int, int) _parseReferencia(String ref) {
    // Formato: "João 15:12" ou "1 João 4:7"
    final match = RegExp(r'^(.+?)\s+(\d+):(\d+)$').firstMatch(ref.trim());
    if (match == null) return (null, 0, 0);

    final livro = match.group(1)!.trim();
    final chapter = int.tryParse(match.group(2) ?? '0') ?? 0;
    final verse = int.tryParse(match.group(3) ?? '0') ?? 0;
    final bookCode = _livros[livro];
    return (bookCode, chapter, verse);
  }
}
