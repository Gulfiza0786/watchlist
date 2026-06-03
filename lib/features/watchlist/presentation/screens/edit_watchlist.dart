import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:washlist_project/features/watchlist/presentation/bloc/watchlist_even.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_state.dart';

class EditWatchlistScreen extends StatelessWidget {
  const EditWatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Watchlist"),
        actions: [
          TextButton(
            onPressed: () {
            },
            child: const Text("Save"),
          ),
        ],
      ),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          final stocks = state.tempStocks;

          if (stocks.isEmpty) {
            return const Center(child: Text("No Stocks"));
          }
          return ReorderableListView.builder(
            itemCount: state.tempStocks.length,
            onReorder: (oldIndex, newIndex) {
              context.read<WatchlistBloc>().add(
                ReorderStocks(oldIndex, newIndex), 
              );
            },
            itemBuilder: (context, index) {
              final stock = state.tempStocks[index];
              return ListTile(
                key: ValueKey(stock.id),
                leading: const Icon(Icons.drag_handle),
                title: Text(stock.name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () { },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
