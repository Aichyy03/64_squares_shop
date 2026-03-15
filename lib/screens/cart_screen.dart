import 'package:flutter/material.dart';
import '../models/product.dart';

class CartScreen extends StatefulWidget {
  final List<Product> cartItems;
  final VoidCallback onCartUpdated;

  const CartScreen({
    super.key,
    required this.cartItems,
    required this.onCartUpdated,
  });

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void removeFromCart(Product product) {
    setState(() {
      widget.cartItems.remove(product);
    });
    widget.onCartUpdated();
  }

  double get totalPrice {
    return widget.cartItems.fold(0, (sum, item) => sum + item.price);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sepetim")),
      body: widget.cartItems.isEmpty
          ? const Center(
              child: Text(
                "Sepetiniz şu an boş. ♟️",
                style: TextStyle(fontSize: 18),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: widget.cartItems.length,
                    itemBuilder: (context, index) {
                      final product = widget.cartItems[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(
                            product.imageUrl,
                          ), // Ürün resmi
                        ),
                        title: Text(product.name),
                        subtitle: Text("${product.price} TL"),
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ), // Çöp kutusu ikonu
                          onPressed: () => removeFromCart(product),
                        ),
                      );
                    },
                  ),
                ),
                // Alt kısımdaki toplam fiyat ve sipariş butonu
                Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Colors.brown.shade50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Toplam: $totalPrice TL",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Sipariş tamamlama simülasyonu
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Siparişiniz alındı! Şah mat! 🏆'),
                            ),
                          );
                        },
                        child: const Text("Tamamla"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
