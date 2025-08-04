const Product = require('../models/Product');
const ProductType = require('../models/ProductType'); // ต้องแน่ใจว่ามี ProductType model ด้วย
// สร้างสินค้าใหม่
exports.createProduct = async (req, res) => {
  try {
    const { name, description, price, productTypeId } = req.body;
    const image_file_name = req.file ? req.file.filename : null;  
    
    // ตรวจสอบว่า productTypeId ที่ส่งมา มีอยู่จริงใน ProductType หรือไม่
    const productType = await ProductType.findByPk(productTypeId);
    if (!productType) {
      return res.status(400).json({ error: 'Invalid productTypeId' });
    }

    const product = await Product.create({
      name,
      description,
      price,
      image: image_file_name,
      productTypeId
     
    });

    res.status(201).json(product);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
};


// แสดงสินค้าทั้งหมด
exports.getProducts = async (req, res) => {
  try {
    const products = await Product.findAll();
    res.status(200).json(products);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

// ค้นหาสินค้าตาม ID
exports.getProductById = async (req, res) => {
  try {
    const product = await Product.findByPk(req.params.id);

    if (!product) {
      return res.status(404).json({ message: 'Product not found' });
    }
    res.status(200).json(product);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

// แก้ไขข้อมูลสินค้า
exports.updateProduct = async (req, res) => {
  try {
    const { name, description, price, productTypeId } = req.body;
    const image_file_name = req.file ? req.file.filename : null;

    const product = await Product.findByPk(req.params.id);
    if (!product) {
      return res.status(404).json({ error: 'Product not found' });
    }

    // แก้ไขข้อมูลสินค้า โดยตรวจสอบว่ามีการอัปโหลดรูปใหม่หรือไม่
    await product.update({
      name,
      description,
      price,
      productTypeId,
      image: image_file_name
    });

    res.json(product);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

// ลบสินค้า
exports.deleteProduct = async (req, res) => {
  try {
    const product = await Product.findByPk(req.params.id);
    if (!product) {
      return res.status(404).json({ error: 'Product not found' });
    }

    await product.destroy();
    res.json({ message: 'Product deleted' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};
