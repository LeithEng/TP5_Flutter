import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/quotes_bloc.dart';
import 'repositories/quote_repository.dart';
import 'services/quote_service.dart';
import 'views/quotes_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuotesBloc(QuoteRepository(QuoteService())),
      child: MaterialApp(
        title: 'TP5 - BLoC',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const QuotesPage(),
      ),
    );
  }
}
