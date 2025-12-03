import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../services/quote_service_dio.dart';

class QuoteScreen extends StatefulWidget {
  const QuoteScreen({Key? key}) : super(key: key);

  @override
  State<QuoteScreen> createState() => _QuoteScreenState();
}

class _QuoteScreenState extends State<QuoteScreen> {
  late Future<Quote> _futureQuote;
  final _quoteService = QuoteServiceDio();

  @override
  void initState() {
    super.initState();
    _loadQuote();
  }

  void _loadQuote() {
    _futureQuote = _quoteService.fetchQuote();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quote')),
      body: Center(
        child: FutureBuilder<Quote>(
          future: _futureQuote,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Erreur lors de la récupération'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () => setState(() => _loadQuote()),
                    child: const Text('Réessayer'),
                  ),
                ],
              );
            } else if (snapshot.hasData) {
              final q = snapshot.data!;
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '"${q.text}"',
                      style: const TextStyle(fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '- ${q.author}',
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => setState(() => _loadQuote()),
                      child: const Text('Nouvelle citation'),
                    ),
                  ],
                ),
              );
            } else {
              return const Text('Aucune donnée');
            }
          },
        ),
      ),
    );
  }
}
