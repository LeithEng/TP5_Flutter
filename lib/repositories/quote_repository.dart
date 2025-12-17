import '../models/quote.dart';
import '../services/quote_service.dart';

class QuoteRepository {
  final QuoteService _service;

  QuoteRepository(this._service);

  Future<List<Quote>> getTop10SortedByAuthor() async {
    final quotes = await _service.fetchQuotes();
    quotes.sort((a, b) => a.author.compareTo(b.author));
    return quotes.take(10).toList();
  }
}
