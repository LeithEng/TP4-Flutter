import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote_http.dart';

class QuoteService {
  static const String _randomAddress = 'https://zenquotes.io/api/random';
  static const String _quotesAddress = 'https://zenquotes.io/api/quotes';

  // Récupère une citation aléatoire
  static Future<Quote> fetchQuote() async {
    final Uri url = Uri.parse(_randomAddress);
    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final List<dynamic> quoteJson =
            json.decode(response.body) as List<dynamic>;
        final Map<String, dynamic> first = Map<String, dynamic>.from(
          quoteJson[0],
        );
        return Quote.fromJSON(first);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }

  // Récupère plusieurs citations
  static Future<List<Quote>> fetchQuotes() async {
    final Uri url = Uri.parse(_quotesAddress);
    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final List<dynamic> quotesJson =
            json.decode(response.body) as List<dynamic>;
        return quotesJson
            .map((json) => Quote.fromJSON(Map<String, dynamic>.from(json)))
            .toList();
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
