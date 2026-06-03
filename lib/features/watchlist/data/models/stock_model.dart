import '../../domain/entities/stock.dart';

class StockModel extends Stock {
  const StockModel({
    required super.id,
    required super.name,
    required super.price,
    required super.change,
  });

  factory StockModel.fromJson(Map<String, dynamic> json) {
    return StockModel(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      change: json['change'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'change': change,
    };
  }
}