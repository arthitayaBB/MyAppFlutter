
import 'package:appproduct/screens/product_type_add_screen.dart';
import 'package:appproduct/services/product_type_service.dart';
import 'package:flutter/material.dart';

class ProductTypeListScreen extends StatefulWidget {
  @override
  _ProductTypeListScreenState createState() => _ProductTypeListScreenState();
}

class _ProductTypeListScreenState extends State<ProductTypeListScreen> {
  final ProductTypeService _productTypeService = ProductTypeService();
  List<dynamic> _productTypes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchProductTypes();
  }

  Future<void> _fetchProductTypes() async {
    final productTypes = await _productTypeService.getAllProductTypes();
    if (productTypes != null) {
      setState(() {
        _productTypes = productTypes;
        _isLoading = false;
      });
    } else {
      setState(() {
        _isLoading = false;
      });
      _showErrorDialog("Failed to load product types.");
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Product Types'),
        backgroundColor: const Color.fromARGB(255, 234, 121, 185),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _productTypes.isEmpty
              ? Center(child: Text('No product types available'))
              : ListView.builder(
                  itemCount: _productTypes.length,
                  itemBuilder: (context, index) {
                    final productType = _productTypes[index];
                    return Card(
                      margin: EdgeInsets.all(8.0), // ระยะห่างรอบ Card
                      elevation: 5, // กำหนดระดับเงา
                      shadowColor: Colors.purple.withOpacity(0.5), // เงาสีม่วง
                      child: Padding(
                        padding: const EdgeInsets.all(16.0), // ระยะห่างภายใน Card
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              productType['productTypeId'].toString(),
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ), // บรรทัดแรกแสดง productTypeId
                            SizedBox(height: 8), // ระยะห่างระหว่างบรรทัด
                            Text(
                              productType['name'],
                              style: TextStyle(fontSize: 16),
                            ), // บรรทัดที่สองแสดงชื่อ
                          ],
                        ),
                      ),
                    );
                  },
                ),
                floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => ProductTypeAddScreen()),
          );
        },
        child: const Icon(Icons.add),
        backgroundColor: const Color.fromARGB(255, 206, 50, 240),
      ),
    );
  }
}
