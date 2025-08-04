import 'package:flutter/material.dart';
import 'product_update_screen.dart';
import '../../services/product_service.dart';

class ProductViewScreen extends StatelessWidget {
  final Map productData;
  const ProductViewScreen({super.key, required this.productData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('รายละเอียดสินค้า'),
        backgroundColor: const Color.fromARGB(255, 137, 196, 230),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 4 / 3, // ปรับอัตราส่วนของรูปภาพ
              child: Image.network(
                ProductService().imageUrl + "/" + productData['image'],
                fit: BoxFit.contain, // ปรับภาพให้พอดีกับพื้นที่
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.broken_image, size: 50), // ไอคอนสำรองเมื่อโหลดภาพไม่ได้
              ),
            ),
            const SizedBox(height: 10),
            Text(
              productData['name'],
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              '${productData['price']} บาท',
              style: const TextStyle(fontSize: 20, color: Colors.green),
            ),
            const SizedBox(height: 15),
            Text(
              productData['description'] ?? 'ไม่มีคำอธิบาย',
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Text(
              'Product TypeID: ${productData['productTypeId'] ?? 'N/A'}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductUpdateScreen(
                      productData: productData,
                    ),
                  ),
                );
              },
            label: const Text('แก้ไขข้อมูล'),
              icon: const Icon(Icons.edit),
              style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 207, 83, 139),
              foregroundColor: Colors.white, // Set your desired color here
              minimumSize: Size(double.infinity, 50),)
              
            ),
          ],
        ),
      ),
    );
  }
}
