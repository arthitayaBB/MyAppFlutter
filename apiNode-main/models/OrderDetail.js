const { Sequelize, DataTypes } = require('sequelize');
const sequelize = require('../config/db');
const Order = require('./Order');  // import โมเดล Order
const Product = require('./Product');  // import โมเดล Product

const OrderDetail = sequelize.define('OrderDetail', {
  orderDetailId: {
    allowNull: false,
    autoIncrement: true,
    primaryKey: true,
    type: Sequelize.INTEGER
  },
  orderId: {
    type: Sequelize.INTEGER,
    references: {
      model: Order, // อ้างอิงไปที่ Order
      key: 'orderId' // ค่าของ orderId ใน Order
    },
    allowNull: false
  },
  productId: {
    type: Sequelize.INTEGER,
    references: {
      model: Product, // อ้างอิงไปที่ Product
      key: 'productId' // ค่าของ productId ใน Product
    },
    allowNull: false
  },
  quantity: {
    type: DataTypes.INTEGER,
    allowNull: false,
    defaultValue: 1
  },
  price: {
    type: DataTypes.FLOAT,
    allowNull: false
  },
  totalPrice: {
    type: DataTypes.FLOAT,
    allowNull: false
  }
}, {
  tableName: 'orderdetails'
});

// สร้างความสัมพันธ์ OrderDetail เชื่อมกับ Order และ Product
OrderDetail.belongsTo(Order, { foreignKey: 'orderId' });
OrderDetail.belongsTo(Product, { foreignKey: 'productId' });

module.exports = OrderDetail;