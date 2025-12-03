import 'package:dio/dio.dart';
import '../api/quote_api_client.dart';
import '../models/quote.dart';

class QuoteServiceDio {
  late final QuoteApiClient _apiClient;

  QuoteServiceDio() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    // Ajout d'un intercepteur pour le logging (optionnel mais utile pour debug)
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
      ),
    );

    _apiClient = QuoteApiClient(dio);
  }

  // Récupère une citation aléatoire
  Future<Quote> fetchQuote() async {
    try {
      final quotes = await _apiClient.getRandomQuote();
      return quotes.first;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // Récupère plusieurs citations
  Future<List<Quote>> fetchQuotes() async {
    try {
      return await _apiClient.getAllQuotes();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timeout';
      case DioExceptionType.badResponse:
        return 'Server error: ${error.response?.statusCode}';
      case DioExceptionType.cancel:
        return 'Request cancelled';
      default:
        return 'Network error: ${error.message}';
    }
  }
}
