import 'package:flutter_bloc/flutter_bloc.dart';

import '../repositories/quote_repository.dart';
import 'quotes_event.dart';
import 'quotes_state.dart';

class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  final QuoteRepository repository;

  QuotesBloc(this.repository) : super(const QuotesInitial()) {
    // Enregistrement du handler pour l'événement LoadQuotesEvent
    on<LoadQuotesEvent>(_onLoadQuotes);
  }

  /// Traite l'événement LoadQuotesEvent
  /// 1. Émet l'état Loading
  /// 2. Appelle le repository pour récupérer les données
  /// 3. Émet l'état Loaded ou Error selon le résultat
  Future<void> _onLoadQuotes(
    LoadQuotesEvent event,
    Emitter<QuotesState> emit,
  ) async {
    emit(const QuotesLoading());

    try {
      final quotes = await repository.getTop10SortedByAuthor();
      emit(QuotesLoaded(quotes));
    } catch (e) {
      emit(QuotesError(e.toString()));
    }
  }
}
