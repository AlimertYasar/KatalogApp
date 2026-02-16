import '../models/product.dart';

class CartItem {
  final Product product;
  int qty;
  CartItem({required this.product, this.qty = 1});
}

class CartModel {
  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList(growable: false);

  bool contains(Product p) => _items.containsKey(p.id);

  int get totalCount => _items.values.fold(0, (a, b) => a + b.qty);

  double get totalPrice => _items.values.fold(0.0, (a, b) => a + (b.product.price * b.qty));

  void add(Product p) {
    final existing = _items[p.id];
    if (existing == null) {
      _items[p.id] = CartItem(product: p, qty: 1);
    } else {
      existing.qty += 1;
    }
  }

  void removeOne(Product p) {
    final existing = _items[p.id];
    if (existing == null) return;
    existing.qty -= 1;
    if (existing.qty <= 0) _items.remove(p.id);
  }

  void removeAll(Product p) {
    _items.remove(p.id);
  }

  void clear() => _items.clear();
}
