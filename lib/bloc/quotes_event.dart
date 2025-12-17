import 'package:equatable/equatable.dart';

/// Classe abstraite pour tous les événements liés aux citations
abstract class QuotesEvent extends Equatable {
  const QuotesEvent();

  @override
  List<Object?> get props => [];
}

/// Événement déclenché pour charger les citations
class LoadQuotesEvent extends QuotesEvent {
  const LoadQuotesEvent();
}
