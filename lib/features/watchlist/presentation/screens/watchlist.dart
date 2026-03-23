import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:washlist_project/features/watchlist/presentation/bloc/watchlist_even.dart';
import 'package:washlist_project/features/watchlist/presentation/screens/edit_watchlist.dart';
import '../bloc/watchlist_bloc.dart';
import '../bloc/watchlist_state.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Watchlist",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: () {
              context.read<WatchlistBloc>().add(StartEditing());

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const EditWatchlistScreen(),
                ),
              );
            },
            child: const Text("Edit",style: TextStyle(fontSize: 17),),
          ),
        ],
      ),
      body: BlocBuilder<WatchlistBloc, WatchlistState>(
        builder: (context, state) {
          final stocks = state.stocks;

          if (stocks.isEmpty) {
            return const Center(child: Text("No Stocks"));
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 25),
            child: ListView.separated(
              itemCount: stocks.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, index) {
                final stock = stocks[index];
                final isPositive = stock.change >= 0;
                return ListTile(
                  title: Text(stock.name,),
                  subtitle: const Text("NSE | EQ"),
                  trailing: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "₹${stock.price}",
                        style: TextStyle(
                          color: isPositive ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,fontSize: 14
                        ),
                      ),
                      Text(
                        "${stock.change}%",
                        style: TextStyle(
                          color: isPositive ? Colors.green : Colors.red,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}