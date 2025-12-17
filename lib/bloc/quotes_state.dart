import 'package:equatable/equatable.dart';

import '../models/quote.dart';

/// Classe abstraite pour tous les états liés aux citations
abstract class QuotesState extends Equatable {
  const QuotesState();

  @override
  List<Object?> get props => [];
}

/// État initial avant tout chargement
class QuotesInitial extends QuotesState {
  const QuotesInitial();
}

/// État pendant le chargement des citations
class QuotesLoading extends QuotesState {
  const QuotesLoading();
}

/// État lorsque les citations sont chargées avec succès
class QuotesLoaded extends QuotesState {
  final List<Quote> quotes;

  const QuotesLoaded(this.quotes);

  @override
  List<Object?> get props => [quotes];
}

/// État en cas d'erreur lors du chargement
class QuotesError extends QuotesState {
  final String message;

  const QuotesError(this.message);

  @override
  List<Object?> get props => [message];
}
