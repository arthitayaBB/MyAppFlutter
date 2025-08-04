const ProductType = require('../models/ProductType');

// สร้างประเภทสินค้าใหม่
exports.createProductType = async (req, res) => {
  try {
    const productType = await ProductType.create(req.body);
    res.status(201).json(productType);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
};

// แสดงประเภทสินค้าทั้งหมด
exports.getProductTypes = async (req, res) => {
  try {
    const productTypes = await ProductType.findAll();
    res.status(200).json(productTypes);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

// ค้นหาประเภทสินค้าตาม ID
exports.getProductTypeById = async (req, res) => {
  try {
    const productType = await ProductType.findByPk(req.params.id);

    if (!productType) {
      return res.status(404).json({ message: 'Product type not found' });
    }
    res.status(200).json(productType);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

// แก้ไขข้อมูลประเภทสินค้า
exports.updateProductType = async (req, res) => {
  try {
    const productType = await ProductType.findByPk(req.params.id);
    if (!productType) {
      return res.status(404).json({ error: 'Product type not found' });
    }
    await productType.update(req.body);
    res.json(productType);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

// ลบประเภทสินค้า
exports.deleteProductType = async (req, res) => {
  try {
    const productType = await ProductType.findByPk(req.params.id);
    if (!productType) {
      return res.status(404).json({ error: 'Product type not found' });
    }

    await productType.destroy();
    res.json({ message: 'Product type deleted' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};