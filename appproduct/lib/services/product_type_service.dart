import 'dart:convert';
import 'package:http/http.dart' as http;

class ProductTypeService {
  final String baseUrl = 'https://apinode-main.onrender.com/api/'; // URL ของ RESTful API

  // ดึงข้อมูล ProductType ทั้งหมด
  Future<List<dynamic>?> getAllProductTypes() async {
    final response = await http.get(
      Uri.parse('$baseUrl/product_types'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }

  // ดึงข้อมูล ProductType ตาม ID
  Future<Map<String, dynamic>?> getProductTypeById(int productTypeId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/product_types/$productTypeId'),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }

  // สร้าง ProductType ใหม่
Future<Map<String, dynamic>?> createProductType(String name) async {
  final response = await http.post(
    Uri.parse('$baseUrl/product_types'),
    headers: {
      'Content-Type': 'application/json', // ระบุประเภทเนื้อหาว่าเป็น JSON
    },
    body: jsonEncode({'name': name}),
  );

  if (response.statusCode == 201) {
    return jsonDecode(response.body);
  } else {
    // คุณสามารถจัดการกับข้อผิดพลาดที่นี่ได้ เช่น
    print('Error: ${response.statusCode} - ${response.body}');
    return null;
  }
}
  // อัปเดตข้อมูล ProductType ตาม ID
  Future<Map<String, dynamic>?> updateProductType(int productTypeId, String name) async {
    final response = await http.put(
      Uri.parse('$baseUrl/product_types/$productTypeId'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name}),
    );
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    }
    return null;
  }

  // ลบ ProductType ตาม ID
  Future<bool> deleteProductType(int productTypeId) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/product_types/$productTypeId'),
    );
    return response.statusCode == 200;
  }
}
