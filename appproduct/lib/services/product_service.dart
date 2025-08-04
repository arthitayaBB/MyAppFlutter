import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ProductService {
// URL ของ RESTful API
  final String baseUrl = 'https://apinode-main.onrender.com/api/';
// URL ของรูปภาพ
  final String imageUrl = 'hhttps://apinode-main.onrender.com/images';
// เพิ่มข้อมูลสินค้าใหม่
  Future<Map<String, dynamic>?> createProduct(File imageFile, String name,
      String description, double price, int productTypeId) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/products'),
    );
    request.fields.addAll({
      'name': name,
      'description': description,
      'price': price.toString(),
      'productTypeId': productTypeId.toString(),
    });
    request.files.add(
      await http.MultipartFile.fromPath('image', imageFile.path),
    );
    var response = await request.send();

    if (response.statusCode == 201) {
      String data = await response.stream.bytesToString();
      return jsonDecode(data);
    } else {
      return null;
    }
  }

  // ดึงข้อมูลสินค้าทั้งหมด
  Future<List<dynamic>> fetchProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data;
    } else {
      throw Exception('ไม่สามารถโหลดข้อมูลสินค้าได้');
    }
  }

  // ค้นหาสินค้าตาม ID
  Future<Map<String, dynamic>?> fetchProductById(int productId) async {
    final response = await http.get(Uri.parse('$baseUrl/products/$productId'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('ไม่พบสินค้า');
    }
  }

  // แก้ไขข้อมูลสินค้า
  Future<Map<String, dynamic>?> updateProduct(int productId, File imageFile,
      String name, String description, double price, int productTypeId) async {
    var request = http.MultipartRequest(
      'PUT',
      Uri.parse('$baseUrl/products/$productId'),
    );
    request.fields.addAll({
      'name': name,
      'description': description,
      'price': price.toString(),
      'productTypeId': productTypeId.toString(),
    });
    request.files.add(
      await http.MultipartFile.fromPath('image', imageFile.path),
    );

    try {
      var response = await request.send();

      if (response.statusCode == 200) {
        String data = await response.stream.bytesToString();
        return jsonDecode(data);
      } else {
        return null;
      }
    } catch (e) {
      throw Exception('เกิดข้อผิดพลาด: $e');
    }
  }
//ดึงข้อมูล ID type
  Future<List<Map<String, dynamic>>> fetchProductTypes() async {
  final response = await http.get(Uri.parse('$baseUrl/product_types')); // เปลี่ยนเป็น endpoint ที่เหมาะสม

  if (response.statusCode == 200) {
    return List<Map<String, dynamic>>.from(jsonDecode(response.body));
  } else {
    throw Exception('ไม่สามารถโหลดประเภทสินค้าได้');
  }
}

  // ลบข้อมูลสินค้าตาม productId
  Future<bool> deleteProduct(int productId) async {
    final response = await http.delete(Uri.parse('$baseUrl/products/$productId'));
    if (response.statusCode == 200) {
      return true;
    } else {
      throw Exception('ไม่สามารถลบข้อมูลสินค้าได้');
    }
  }

  // ฟังก์ชันดึงข้อมูลสินค้าพร้อมรูปภาพ
  Future<List<Map<String, dynamic>>> fetchProductsWithImages() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));

    if (response.statusCode == 200) {
      List<dynamic> products = jsonDecode(response.body);
      // เพิ่ม URL ของรูปภาพในข้อมูลสินค้าที่ดึงมา
      return products.map((product) {
        product['image'] = '$imageUrl/${product['image']}'; // ปรับให้มี URL รูปภาพที่ถูกต้อง
        return product;
      }).toList().cast<Map<String, dynamic>>();
    } else {
      throw Exception('ไม่สามารถโหลดข้อมูลสินค้าได้');
    }
  }

}
