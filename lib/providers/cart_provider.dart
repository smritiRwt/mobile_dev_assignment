import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount {
    return _items.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalAmount {
    return _items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  bool get isEmpty => _items.isEmpty;

  CartItem? getItemByProductId(int productId) {
    try {
      return _items.firstWhere((item) => item.product.id == productId);
    } catch (e) {
      return null;
    }
  }

  void addToCart(Product product) {
    final existingItem = getItemByProductId(product.id);
    
    if (existingItem != null) {
      existingItem.quantity += 1;
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }
    
    notifyListeners();
  }

  void removeFromCart(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final item = getItemByProductId(productId);
    if (item != null) {
      item.quantity = quantity;
      notifyListeners();
    }
  }

  void increaseQuantity(int productId) {
    final item = getItemByProductId(productId);
    if (item != null) {
      item.quantity += 1;
      notifyListeners();
    }
  }

  void decreaseQuantity(int productId) {
    final item = getItemByProductId(productId);
    if (item != null) {
      if (item.quantity > 1) {
        item.quantity -= 1;
      } else {
        removeFromCart(productId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  int getProductQuantity(int productId) {
    final item = getItemByProductId(productId);
    return item?.quantity ?? 0;
  }

  bool isProductInCart(int productId) {
    return getItemByProductId(productId) != null;
  }

  double getItemTotal(int productId) {
    final item = getItemByProductId(productId);
    return item?.totalPrice ?? 0.0;
  }
}
