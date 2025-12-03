import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class QuoteService {
  static const String _address = 'https://zenquotes.io/api/random';

  static Future<Quote> fetchQuote() async {
    final Uri url = Uri.parse(_address);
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
}
