class Product {
  final int id;
  final String title;
  final String description;
  final double price;
  final String? imageUrl; // network
  final String? assetImage; // local asset fallback

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.imageUrl,
    this.assetImage,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    // wantapi benzeri kaynaklarda alanlar farklı olabilir, bu yüzden toleranslıyız.
    final id = _asInt(json['id'] ?? json['product_id'] ?? 0);
    final title = (json['title'] ?? json['name'] ?? json['product_title'] ?? 'Ürün').toString();
    final description = (json['description'] ?? json['desc'] ?? json['product_description'] ?? '').toString();
    final price = _asDouble(json['price'] ?? json['product_price'] ?? 0);
    final imageUrl = (json['image'] ?? json['image_url'] ?? json['thumbnail'] ?? json['img'] ?? '').toString();
    return Product(
      id: id,
      title: title,
      description: description.isEmpty ? 'Açıklama bulunamadı.' : description,
      price: price,
      imageUrl: imageUrl.isEmpty ? null : imageUrl,
      assetImage: null,
    );
  }

  static int _asInt(dynamic v) {
    if (v is int) return v;
    if (v is double) return v.toInt();
    return int.tryParse(v.toString()) ?? 0;
  }

  static double _asDouble(dynamic v) {
    if (v is double) return v;
    if (v is int) return v.toDouble();
    // "1,99" gibi durumlara tolerans
    final s = v.toString().replaceAll(',', '.');
    return double.tryParse(s) ?? 0.0;
  }
}
