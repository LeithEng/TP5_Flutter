import 'package:flutter/foundation.dart';

import '../models/quote.dart';
import '../repositories/quote_repository.dart';

class QuotesViewModel extends ChangeNotifier {
  final QuoteRepository _repository;

  QuotesViewModel(this._repository);

  List<Quote> _quotes = [];
  bool _isLoading = false;
  String? _error;

  List<Quote> get quotes => _quotes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadQuotes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _quotes = await _repository.getTop10SortedByAuthor();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
