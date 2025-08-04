const { Sequelize, DataTypes } = require('sequelize');
const sequelize = require('../config/db');
const ProductType = require('./ProductType');  // import โมเดล ProductType

const Product = sequelize.define('Product', {
  productId: {
    allowNull: false,
    autoIncrement: true,
    primaryKey: true,
    type: Sequelize.INTEGER
  },
  name: {
    type: DataTypes.TEXT,
    allowNull: false
  },
  description: {
    type: DataTypes.TEXT,
    allowNull: true
  },
  price: {
    type: DataTypes.FLOAT,
    allowNull: false
  },
  image: {  // ฟิลด์สำหรับจัดเก็บ URL ของรูปภาพ
    type: DataTypes.STRING,
    allowNull: true
  },
  productTypeId: {
    type: Sequelize.INTEGER,
    references: {
      model: ProductType, // อ้างอิงไปที่ ProductType
      key: 'productTypeId' // ค่าของ productTypeId ใน ProductType
    },
    allowNull: false
  }
}, {
  tableName: 'products'
});

// สร้างความสัมพันธ์ Product เชื่อมกับ ProductType
Product.belongsTo(ProductType, { foreignKey: 'productTypeId' });

module.exports = Product;