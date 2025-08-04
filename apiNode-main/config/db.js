const { Sequelize } = require('sequelize');

const sequelize = new Sequelize('apinodedb_9w5e', 'node_db_user', 'KnEDuTlH83R7MweVvoKzQTshvlSCLobb', {
host: 'dpg-cshh4qaj1k6c7397mi60-a',
dialect: 'postgres',
});

module.exports = sequelize;