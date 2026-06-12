const mysql = require("mysql2");
const config = require("../config/config");

const pool = mysql.createPool({
  host: config.db.host,
  user: config.db.user,
  password: config.db.password,
  database: config.db.database,
  port: config.db.port,

  ssl: {
     rejectUnauthorized: false,
  },

  waitForConnections: true,
  connectionLimit: 25,
  queueLimit: 0,
});

// Function to run queries using the pool
const db = (...args) => {
  return new Promise((resolve, reject) => {
    pool.query(...args, (err, results) => {
      if (err) {
        console.error("Database query error:", err);
        reject(err);
      } else {
        resolve(results);
      }
    });
  });
};

// Gracefully close the pool when the application exits
process.on("SIGINT", () => {
  pool.end((err) => {
    if (err) {
      console.error("Error closing MySQL pool:", err);
    } else {
      console.log("MySQL pool closed gracefully.");
    }
    process.exit(err ? 1 : 0);
  });
});

module.exports = db;
