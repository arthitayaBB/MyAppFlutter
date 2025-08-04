const { Sequelize, DataTypes } = require('sequelize');
const sequelize = require('../config/db');
const User = require('./User');  // import โมเดล User

const Order = sequelize.define('Order', {
  orderId: {
    allowNull: false,
    autoIncrement: true,
    primaryKey: true,
    type: Sequelize.INTEGER
  },
  userId: {
    type: Sequelize.INTEGER,
    references: {
      model: User, // อ้างอิงไปที่ User
      key: 'userId' // ค่าของ userId ใน User
    },
    allowNull: false
  },
  orderDate: {
    type: DataTypes.DATE,
    defaultValue: Sequelize.NOW,  // ค่าเริ่มต้นเป็นเวลาปัจจุบัน
    allowNull: false
  },
  totalAmount: {
    type: DataTypes.FLOAT,
    allowNull: false
  }
}, {
  tableName: 'orders'
});

// สร้างความสัมพันธ์ Order เชื่อมกับ User
Order.belongsTo(User, { foreignKey: 'userId' });

module.exports = Order;
