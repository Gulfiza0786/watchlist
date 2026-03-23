import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:washlist_project/features/watchlist/domain/entities/stock.dart';
import 'package:washlist_project/features/watchlist/presentation/bloc/watchlist_even.dart';
import 'package:washlist_project/features/watchlist/presentation/bloc/watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(WatchlistState.initial()) {

    // 🔹 Load initial data
    on<LoadWatchlist>((event, emit) {
      final sampleStocks = [
        const Stock(id: "1", name: "HDFCBANK", price: 966.95, change: 0.10),
        const Stock(id: "2", name: "ASIANPAINT", price: 2537.40, change: 0.26),
        const Stock(id: "3", name: "RELIANCE", price: 1374.10, change: -0.32),
        const Stock(id: "4", name: "NIFTY IT", price: 35185.65, change: 2.55),
        const Stock(id: "5", name: "MRF", price: 147625.00, change: 0.37),
      ];

      emit(state.copyWith(stocks: sampleStocks));
    });
    on<StartEditing>((event, emit) {
      emit(state.copyWith(
        tempStocks: List<Stock>.from(state.stocks),
        isEditing: true,
      ));
    });

    on<ReorderStocks>((event, emit) {
      final list = List<Stock>.from(state.tempStocks);

      int oldIndex = event.oldIndex;
      int newIndex = event.newIndex;

      if (newIndex > oldIndex) {
        newIndex -= 1;
      }
      final item = list.removeAt(oldIndex);
      list.insert(newIndex, item);

      emit(state.copyWith(tempStocks: list));
    });
  }
}