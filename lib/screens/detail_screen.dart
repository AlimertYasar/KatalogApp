import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/cart_scope.dart';
import '../widgets/money.dart';

class DetailScreen extends StatelessWidget {
  final Product product;
  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartNotifier = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Hero(
            tag: 'p_${product.id}',
            child: ClipRRect(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                height: 240,
                child: _Image(product: product),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            product.title,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),
          Text(
            formatTry(product.price),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            product.description,
            style: const TextStyle(height: 1.35),
          ),
          const SizedBox(height: 22),
          ValueListenableBuilder(
            valueListenable: cartNotifier,
            builder: (context, cart, _) {
              final inCart = cart.contains(product);
              return FilledButton.icon(
                onPressed: () {
                  if (inCart) {
                    cart.removeAll(product);
                  } else {
                    cart.add(product);
                  }
                  cartNotifier.notifyListeners();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(inCart ? 'Sepetten çıkarıldı' : 'Sepete eklendi')),
                  );
                },
                icon: Icon(inCart ? Icons.remove_shopping_cart : Icons.add_shopping_cart),
                label: Text(inCart ? 'Sepetten Çıkar' : 'Sepete Ekle'),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _Image extends StatelessWidget {
  final Product product;
  const _Image({required this.product});

  @override
  Widget build(BuildContext context) {
    if (product.assetImage != null) {
      return Image.asset(product.assetImage!, fit: BoxFit.cover);
    }
    if (product.imageUrl != null) {
      return Image.network(
        product.imageUrl!,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _fallback(),
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return Center(
            child: CircularProgressIndicator(value: progress.expectedTotalBytes == null
                ? null
                : progress.cumulativeBytesLoaded / progress.expectedTotalBytes!),
          );
        },
      );
    }
    return _fallback();
  }

  Widget _fallback() => Container(
        color: Colors.black12,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined),
      );
}
