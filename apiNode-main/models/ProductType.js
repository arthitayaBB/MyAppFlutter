const { Sequelize, DataTypes } = require('sequelize');
const sequelize = require('../config/db');

const ProductType = sequelize.define('ProductType', {
  productTypeId: {
    allowNull: false,
    autoIncrement: true,
    primaryKey: true,
    type: Sequelize.INTEGER
  },
  name: {
    type: DataTypes.STRING,
    allowNull: false
  }
}, {
  tableName: 'product_types'
});

module.exports = ProductType; 