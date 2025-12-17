import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/quote.dart';

class QuoteService {
  final http.Client _client;

  QuoteService({http.Client? client}) : _client = client ?? http.Client();

  Future<List<Quote>> fetchQuotes() async {
    // Pour le web, on utilise un proxy CORS (sinon on aura une erreur)

    // Pour mobile/desktop, on utilise l'API directement

    const directUrl = 'https://zenquotes.io/api/quotes';

    // Ajouter un timestamp pour éviter le cache, sans ce timestamp, le bouton actualiser sur la version web va afficher les memes citations
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    final corsProxyUrl =
        'https://api.allorigins.win/raw?url=https://zenquotes.io/api/quotes&_t=$timestamp';

    // Essayer d'abord l'URL directe, puis le proxy en cas d'erreur CORS
    Uri uri = Uri.parse(directUrl);

    try {
      final response = await _client.get(uri);
      if (response.statusCode == 200) {
        return _parseQuotes(response.body);
      }
    } catch (e) {
      uri = Uri.parse(corsProxyUrl);
    }

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Erreur réseau: ${response.statusCode}');
    }

    return _parseQuotes(response.body);
  }

  List<Quote> _parseQuotes(String body) {
    final List<dynamic> data = jsonDecode(body) as List<dynamic>;
    return data
        .whereType<Map<String, dynamic>>()
        .map((e) => Quote.fromJson(e))
        .toList();
  }
}
