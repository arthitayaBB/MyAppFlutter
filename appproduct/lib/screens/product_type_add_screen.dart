import 'package:flutter/material.dart';
import 'package:appproduct/services/product_type_service.dart';

class ProductTypeAddScreen extends StatefulWidget {
  @override
  _ProductTypeAddScreenState createState() => _ProductTypeAddScreenState();
}

class _ProductTypeAddScreenState extends State<ProductTypeAddScreen> {
  final ProductTypeService _productTypeService = ProductTypeService();
  final TextEditingController _nameController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _addProductType() async {
    if (_nameController.text.isEmpty) {
      _showErrorDialog("Please enter a product type name.");
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final result = await _productTypeService.createProductType(_nameController.text);
    
    setState(() {
      _isLoading = false;
    });

    if (result != null) {
      Navigator.pop(context, true);
    } else {
      _showErrorDialog("Failed to add product type.");
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error', style: TextStyle(color: Colors.red)),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK', style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Product Type'),
        backgroundColor: Colors.purple, // สีพื้นหลังของ AppBar
      ),
      backgroundColor: Color(0xFFF3E5F5), // สีพื้นหลังของ Scaffold
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Product Type Name',
                labelStyle: TextStyle(color: Colors.purple), // สีของ label
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0), // มุมโค้ง
                  borderSide: BorderSide(color: Colors.purple), // สีของกรอบ
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  borderSide: BorderSide(color: Colors.purpleAccent), // สีของกรอบเมื่อโฟกัส
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _addProductType,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple, // สีพื้นหลังของปุ่ม
                foregroundColor: Colors.white, // สีข้อความบนปุ่ม
              ),
              child: _isLoading 
                ? CircularProgressIndicator(color: Colors.white) 
                : Text('Add Product Type'),
            ),
          ],
        ),
      ),
    );
  }
}
