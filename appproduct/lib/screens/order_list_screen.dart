import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class OrderService {
  final String baseUrl = 'http://192.168.0.24:3000/api/orders'; // URL ของ RESTful API

  Future<List<Map<String, dynamic>>> getOrders() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(json.decode(response.body));
    } else {
      throw Exception('Failed to load orders');
    }
  }
}

class OrderListScreen extends StatefulWidget {
  const OrderListScreen({Key? key}) : super(key: key);

  @override
  State<OrderListScreen> createState() => _OrderListScreenState();
}

class _OrderListScreenState extends State<OrderListScreen> {
  final OrderService _orderService = OrderService();
  List<Map<String, dynamic>> _orders = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchOrders();
  }

  Future<void> _fetchOrders() async {
    try {
      final orders = await _orderService.getOrders();
      setState(() {
        _orders = orders;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false; // หยุดโหลดหากมีข้อผิดพลาด
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading orders: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการออร์เดอร์'),
        backgroundColor: const Color.fromARGB(255, 223, 126, 240), // เปลี่ยนสี AppBar เป็นสีม่วง
      ),
      body: Container(
        color: Colors.purple[50], // เปลี่ยนสีพื้นหลังเป็นสีม่วงอ่อน
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : _orders.isEmpty
                ? const Center(child: Text('ไม่มีออร์เดอร์'))
                : ListView.builder(
                    itemCount: _orders.length,
                    itemBuilder: (context, index) {
                      final order = _orders[index];
                      return Card(
                        margin: const EdgeInsets.all(8.0),
                        elevation: 5,
                        shadowColor: Colors.purple.withOpacity(0.3), // เงาสีม่วง
                        child: ListTile(
                          title: Text(
                            'Order ID: ${order['orderId']}',
                            style: TextStyle(
                              color: Colors.purple[800], // เปลี่ยนสีข้อความ
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Customer ID: ${order['userId']}'),
                              Text('Total Price: \$${order['totalAmount'].toStringAsFixed(2)}'), // แสดงราคาสินค้า
                              Text('Order Date: ${order['orderDate']}'),
                            ],
                          ),
                          tileColor: Colors.white, // เปลี่ยนสีพื้นของ ListTile
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0), // ขอบมน
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
