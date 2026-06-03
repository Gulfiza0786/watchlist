
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:washlist_project/features/watchlist/presentation/bloc/watchlist_even.dart';
import 'package:washlist_project/features/watchlist/presentation/screens/watchlist.dart';
import 'features/watchlist/presentation/bloc/watchlist_bloc.dart';


void main() {
  runApp(
    BlocProvider(
      create: (_) => WatchlistBloc()..add(LoadWatchlist()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WatchlistScreen(),
    );
  }
}