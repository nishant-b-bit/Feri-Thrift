import '../models/product.dart';

class ProductService {
  static final ProductService instance = ProductService._();
  ProductService._();

  // Temporary in-memory list for testing
  final List<Product> _products = [
    Product(id: '1', title: 'Vintage Jacket', price: 3800),
    Product(id: '2', title: 'Nike Shoes', price: 4500),
  ];

  Product? getById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  void updatePrice(String id, double newPrice) {
    final index = _products.indexWhere((p) => p.id == id);
    if (index != -1) {
      // Since price is final in our basic model, we replace the whole object
      _products[index] = Product(
        id: _products[index].id,
        title: _products[index].title,
        price: newPrice,
      );
    }
  }
}