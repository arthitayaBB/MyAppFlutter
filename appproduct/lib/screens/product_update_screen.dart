import 'package:flutter/material.dart';
import 'product_list_screen.dart';
import '../../services/product_service.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ProductUpdateScreen extends StatefulWidget {
  final Map productData;
  const ProductUpdateScreen({super.key, required this.productData});

  @override
  State<ProductUpdateScreen> createState() => _ProductUpdateScreenState();
}

class _ProductUpdateScreenState extends State<ProductUpdateScreen> {
  File? _image;
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _pronameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _productTypeIdController = TextEditingController();
  final ProductService _productService = ProductService();

  Future<void> _pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _pronameController.text = widget.productData['name'];
    _descriptionController.text = widget.productData['description'];
    _priceController.text = widget.productData['price'].toString();
    _productTypeIdController.text = widget.productData['productTypeId'].toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('แก้ไขข้อมูลสินค้า'),
        backgroundColor: const Color.fromARGB(255, 234, 121, 185),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: 150,
                child: _image != null
                    ? Image.file(_image!)
                    : Image.network(
                        "${ProductService().imageUrl}/${widget.productData['image']}",
                      ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.camera),
                    icon: Icon(Icons.camera_alt), // ไอคอนถ่ายรูป
                    label: Text('ถ่ายรูป'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 226, 143, 201), // สีพื้นหลัง
                      foregroundColor: Colors.white, // สีข้อความ
                    ),
                  ),
                  SizedBox(width: 20),
                ElevatedButton.icon(
                    onPressed: () => _pickImage(ImageSource.gallery),
                    icon: Icon(Icons.photo_library), // ไอคอนเลือกรูปจากแกลเลอรี
                    label: Text('เลือกรูปจากแกลเลอรี'),
                       style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 114, 197, 248), // สีพื้นหลัง
                      foregroundColor: Colors.white, // สีข้อความ
                    ),
                  ),
                ],
              ),
              TextField(
                controller: _pronameController,
                decoration: InputDecoration(labelText: 'ชื่อสินค้า'),
              ),
              TextField(
                controller: _descriptionController,
                decoration: InputDecoration(labelText: 'คำอธิบายสินค้า'),
              ),
              TextField(
                controller: _priceController,
                decoration: InputDecoration(labelText: 'ราคา'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
              TextField(
                controller: _productTypeIdController,
                decoration: InputDecoration(labelText: 'ประเภทสินค้า ID'),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                     String proname = _pronameController.text;
                    double price = double.parse(_priceController.text);
                    String description = _descriptionController.text;
                     int productTypeId = int.parse(_productTypeIdController.text);


                final upload = await _productService.updateProduct(
                  widget.productData['productId'],
                  _image ?? File(widget.productData['image']), // ตรวจสอบว่า _image มีค่าหรือไม่
                  proname,
                  description,
                  price,
                  productTypeId,
                );
                  if (upload != null) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('แก้ไขข้อมูลสำเร็จ'),
                    ));
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                          builder: (context) => ProductListScreen()),
                      (Route<dynamic> route) => false,
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.red,
                      content: Text('การแก้ไขข้อมูลล้มเหลว'),
                    ));
                  }
                },
                icon: Icon(Icons.save),
                label: Text('แก้ไขข้อมูล'),
                  style: ElevatedButton.styleFrom(
                       backgroundColor: const Color.fromARGB(255, 72, 204, 169),  // สีพื้นหลัง
                      foregroundColor: Colors.white, // สีข้อความ
                  )
              ),

              
              ElevatedButton.icon(
                onPressed: () async {
                  final confirmDelete = await showDialog<bool>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('ยืนยันการลบ'),
                      content: Text('คุณต้องการลบสินค้านี้หรือไม่?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          child: Text('ยกเลิก'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(true),
                          child: Text('ยืนยัน'),
                        ),
                      ],
                    ),
                  );

                  if (confirmDelete == true) {
                    final result = await _productService
                        .deleteProduct(widget.productData['productId']);
                    if (result) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('ลบสินค้าสำเร็จ'),
                      ));
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                            builder: (context) => ProductListScreen()),
                        (Route<dynamic> route) => false,
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        backgroundColor: Colors.red,
                        content: Text('การลบล้มเหลว'),
                      ));
                    }
                  }
                },
                icon: Icon(Icons.delete),
                label: Text('ลบข้อมูล'),
                style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 228, 89, 115), // สีพื้นหลัง
                      foregroundColor: Colors.white, // สีข้อความ
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
}
