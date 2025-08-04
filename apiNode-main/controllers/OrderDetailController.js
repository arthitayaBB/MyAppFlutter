const OrderDetail = require('../models/OrderDetail');

// สร้างรายละเอียดคำสั่งซื้อใหม่
exports.createOrderDetail = async (req, res) => {
  try {
    const orderDetail = await OrderDetail.create(req.body);
    res.status(201).json(orderDetail);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
};

// แสดงรายละเอียดคำสั่งซื้อทั้งหมด
exports.getOrderDetails = async (req, res) => {
  try {
    const orderDetails = await OrderDetail.findAll();
    res.status(200).json(orderDetails);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

// ค้นหารายละเอียดคำสั่งซื้อด้วย ID
exports.getOrderDetailById = async (req, res) => {
  try {
    const orderDetail = await OrderDetail.findByPk(req.params.id);

    if (!orderDetail) {
      return res.status(404).json({ message: 'OrderDetail not found' });
    }
    res.status(200).json(orderDetail);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
};

// อัปเดตรายละเอียดคำสั่งซื้อ
exports.updateOrderDetail = async (req, res) => {
  try {
    const orderDetail = await OrderDetail.findByPk(req.params.id);
    if (!orderDetail) {
      return res.status(404).json({ error: 'OrderDetail not found' });
    }
    await orderDetail.update(req.body);
    res.json(orderDetail);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};

// ลบรายละเอียดคำสั่งซื้อ
exports.deleteOrderDetail = async (req, res) => {
  try {
    const orderDetail = await OrderDetail.findByPk(req.params.id);
    if (!orderDetail) {
      return res.status(404).json({ error: 'OrderDetail not found' });
    }

    await orderDetail.destroy();
    res.json({ message: 'OrderDetail deleted' });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
};