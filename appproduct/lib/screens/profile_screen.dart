import 'package:appproduct/screens/order_list_screen.dart';
import 'package:appproduct/screens/product_list_screen.dart';
import 'package:appproduct/screens/product_type_list_screen.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'login_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> user;
  final ApiService _apiService = ApiService();

  ProfileScreen({required this.user});

  void _deleteAccount(BuildContext context) async {
    final success = await _apiService.deleteAccount(user['userId']);
    if (success) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete account')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[100], // Pastel orange background
      appBar: AppBar(
        title: Text('Profile ${user['username']}'),
        backgroundColor: const Color(0xFFFFCC80), // Light pastel orange for AppBar
      ),
    body: Padding(
  padding: EdgeInsets.all(16.0),
  child: Center(
    child: SingleChildScrollView(
      child: Column(
        children: [
          Text(
            'Welcome Admin, ${user['username']}',
            style: TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
              color: Colors.orange[900],
            ),
          ),
          SizedBox(height: 20),
          Image.network(
            'http://103.107.52.63/proa/images/Logo.png',
            width: 200,
            height: 200,
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditProfileScreen(user: user),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD3E5B5),
                    foregroundColor: Colors.black,
                  ),
                  icon: Icon(Icons.edit),
                  label: Text('แก้ไขโปรไฟล์'),
                ),
              ),
              SizedBox(width: 20),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _deleteAccount(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFABAB),
                    foregroundColor: Colors.white,
                  ),
                  icon: Icon(Icons.delete),
                  label: Text('ลบบัญชี'),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Column(
            children: [
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ProductListScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE0BBE4),
                    foregroundColor: Colors.black,
                  ),
                  icon: Icon(Icons.list),
                  label: Text('รายการสินค้า'),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ProductTypeListScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 157, 230, 253),
                    foregroundColor: Colors.black,
                  ),
                  icon: Icon(Icons.category),
                  label: Text('เพิ่มประเภทสินค้า'),
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const OrderListScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB9FBC0),
                    foregroundColor: Colors.black,
                  ),
                  icon: Icon(Icons.shopping_cart),
                  label: Text('ออร์เดอร์ลูกค้า'),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  ),
),

    );
  }
}
