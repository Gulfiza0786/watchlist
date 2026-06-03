import 'package:washlist_project/features/watchlist/domain/entities/stock.dart';

class WatchlistState {
  final List<Stock> stocks;
  final List<Stock> tempStocks;
  final bool isEditing;

  const WatchlistState({
    required this.stocks,
    required this.tempStocks,
    required this.isEditing,
  });
  factory WatchlistState.initial() {
    return const WatchlistState(
      stocks: [],
      tempStocks: [],
      isEditing: false,
    );
  }

  WatchlistState copyWith({
    List<Stock>? stocks,
    List<Stock>? tempStocks,
    bool? isEditing,
  }) {
    return WatchlistState(
      stocks: stocks ?? this.stocks,
      tempStocks: tempStocks ?? this.tempStocks,
      isEditing: isEditing ?? this.isEditing,
    );
  }
}