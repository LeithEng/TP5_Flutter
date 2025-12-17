import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'repositories/quote_repository.dart';
import 'services/quote_service.dart';
import 'viewmodels/quotes_view_model.dart';
import 'views/quotes_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => QuotesViewModel(QuoteRepository(QuoteService())),
        ),
      ],
      child: MaterialApp(
        title: 'TP5',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const QuotesPage(),
      ),
    );
  }
}
