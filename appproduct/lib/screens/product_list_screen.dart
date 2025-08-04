import 'package:flutter/material.dart';
import '../services/product_service.dart'; // Import product service
import 'product_view_screen.dart'; // Product view screen
import 'product_add_screen.dart'; // Product add screen

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final ProductService _productService = ProductService();

  // Fetch products using ProductService
  Future<List<dynamic>> _fetchProducts() async {
    return await _productService.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      appBar: AppBar(
        title: const Text(
            'รายการสินค้า',
            style: TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 63, 97, 153),// ชื่อฟอนต์ที่ต้องการใช้
            ),
          ),
        
        backgroundColor: const Color.fromARGB(255, 184, 133, 231),
        leading: IconButton( // เพิ่มปุ่มกลับที่นี่
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // กลับไปยังหน้าก่อนหน้า
          },
        ),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No products available'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final product = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  elevation: 4, 
                  shadowColor: Colors.blueAccent,// Add shadow to Card
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16.0), // Padding inside ListTile
                    leading: ClipOval(
                      child: Image.network(
                        '${_productService.imageUrl}/${product['image'] ?? ''}',
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, size: 50),
                      ),
                    ),
                    title: Text(
                      product['name'] ?? 'No Name',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '\$${product['price'].toString()}',
                      style: const TextStyle(color: Colors.green),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductViewScreen(
                            productData: product, // Pass the entire product data
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductAddScreen()),
          );
        },
        child: const Icon(Icons.add),
        backgroundColor: const Color.fromARGB(255, 206, 50, 240),
      ),
    );
  }
}
