import 'package:flutter/material.dart';
import '../widgets/cart_scope.dart';
import '../widgets/money.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartNotifier = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Sepet')),
      body: ValueListenableBuilder(
        valueListenable: cartNotifier,
        builder: (context, cart, _) {
          if (cart.items.isEmpty) {
            return const Center(child: Text('Sepetin boş.'));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(12),
                  itemBuilder: (_, i) {
                    final item = cart.items[i];
                    return ListTile(
                      leading: CircleAvatar(
                        child: Text(item.qty.toString()),
                      ),
                      title: Text(item.product.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                      subtitle: Text('Birim: ${formatTry(item.product.price)}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Azalt',
                            onPressed: () {
                              cart.removeOne(item.product);
                              cartNotifier.notifyListeners();
                            },
                            icon: const Icon(Icons.remove_circle_outline),
                          ),
                          IconButton(
                            tooltip: 'Arttır',
                            onPressed: () {
                              cart.add(item.product);
                              cartNotifier.notifyListeners();
                            },
                            icon: const Icon(Icons.add_circle_outline),
                          ),
                          IconButton(
                            tooltip: 'Sil',
                            onPressed: () {
                              cart.removeAll(item.product);
                              cartNotifier.notifyListeners();
                            },
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ],
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemCount: cart.items.length,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Toplam: ${formatTry(cart.totalPrice)}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                    ),
                    FilledButton(
                      onPressed: () {
                        cart.clear();
                        cartNotifier.notifyListeners();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Sipariş simülasyonu: Sepet temizlendi')),
                        );
                      },
                      child: const Text('Checkout'),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
