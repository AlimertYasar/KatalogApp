import '../models/product.dart';

/// İnternet yoksa otomatik kullanılan yerel demo veri.
const List<Product> demoProducts = [
  Product(
    id: 1,
    title: 'AirPods Pro',
    description: 'Yüksek kalite ses ve aktif gürültü engelleme.',
    price: 2499.0,
    assetImage: 'assets/images/airpods.png',
  ),
  Product(
    id: 2,
    title: 'iPhone 15',
    description: 'Yeni nesil iPhone. Hızlı, güçlü, şık.',
    price: 44999.0,
    assetImage: 'assets/images/iphone.png',
  ),
  Product(
    id: 3,
    title: 'MacBook Pro',
    description: 'Geliştiriciler için performans canavarı laptop.',
    price: 74999.0,
    assetImage: 'assets/images/macbook.png',
  ),
  Product(
    id: 4,
    title: 'HomePod Mini',
    description: 'Kompakt akıllı hoparlör. Harika ses.',
    price: 3999.0,
    assetImage: 'assets/images/homepod.png',
  ),
];
