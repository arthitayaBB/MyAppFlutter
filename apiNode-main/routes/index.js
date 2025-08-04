const express = require('express');
const multer = require('multer');
const fs = require('fs');
const path = require('path');
const router = express.Router();
const userController = require('../controllers/userController');
const productController = require('../controllers/ProductController');
const productTypeController = require('../controllers/ProductTypeController');
const orderController = require('../controllers/OrderController');
const orderDetailController = require('../controllers/OrderDetailController');



// กำหนดโฟลเดอร์สำหรับจัดเก็บไฟล์ที่อัพโหลด

const upload_path = './public/images';

// ตรวจสอบว่ามีโฟลเดอร์ uploads หรือไม่
if (!fs.existsSync(upload_path)) {
    // ถ้าไม่มีให้สร้างใหม่
    fs.mkdirSync(upload_path, { recursive: true });
}

// ตั้งค่าการใช้งาน multer สำหรับจัดการไฟล์อัปโหลด
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        // กำหนดให้ส่งไฟล์ไปที่โฟลเดอร์ public/images
        cb(null, 'public/images/');
    },
    filename: (req, file, cb) => {
        // ตั้งชื่อไฟล์โดยใช่วันที่และเวลาปัจจุบัน
        cb(null, Date.now() + path.extname(file.originalname));
    },
});

const upload = multer({ storage: storage });

// User routes
// Route สำหรับสร้างผู้ใช้พร้อมรูปภาพ
router.post('/login', userController.login);
router.post('/users', userController.createUser);
router.get('/users', userController.getUsers);
router.get('/users/:id', userController.getUserById);
router.put('/users/:id', userController.updateUser);
router.delete('/users/:id', userController.deleteUser);

// Product routes
/*router.post('/products', productController.createProduct);
router.get('/products', productController.getProducts);
router.get('/products/:id', productController.getProductById);
router.put('/products/:id', productController.updateProduct);
router.delete('/products/:id', productController.deleteProduct);*/

// Product Type routes
router.post('/product_types', productTypeController.createProductType);
router.get('/product_types', productTypeController.getProductTypes);
router.get('/product_types/:id', productTypeController.getProductTypeById);
router.put('/product_types/:id', productTypeController.updateProductType);
router.delete('/product_types/:id', productTypeController.deleteProductType);

// สำหรับ Order
router.post('/orders', orderController.createOrder);
router.get('/orders', orderController.getOrders);
router.get('/orders/:id', orderController.getOrderById);
router.put('/orders/:id', orderController.updateOrder);
router.delete('/orders/:id', orderController.deleteOrder);

// สำหรับ OrderDetail
router.post('/orderdetails', orderDetailController.createOrderDetail);
router.get('/orderdetails', orderDetailController.getOrderDetails);
router.get('/orderdetails/:id', orderDetailController.getOrderDetailById);
router.put('/orderdetails/:id', orderDetailController.updateOrderDetail);
router.delete('/orderdetails/:id', orderDetailController.deleteOrderDetail);

// Product routes

// กำหนดเส้นทางหรือ url สำหรับเรียกใช้งานแต่ละ api
router.post('/products', upload.single('image'), productController.createProduct); // เพิ่มรูปภาพ
router.get('/products', productController.getProducts);
router.get('/products/:id', productController.getProductById);
router.put('/products/:id', upload.single('image'), productController.updateProduct); // แก้ไขข้อมูลพร้อมอัปโหลดรูปภาพ
router.delete('/products/:id', productController.deleteProduct);




module.exports = router;