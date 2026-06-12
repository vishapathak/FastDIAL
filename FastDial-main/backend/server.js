const dotenv = require("dotenv");
const config = require("./config/config");

process.on("uncaughtException", (err) => {
  console.log("UNCAUGHT EXCEPTION! Shutting down service!");
  console.log(err.name, err.message);
  process.exit(1);
});

// dotenv.config(); // Now loading from centralized config

const httpServer = require("./app");

const port = config.server.port;

const server = httpServer.listen(port, () => {
  console.log(`Server running on port ${port}`);
});

process.on("unhandledRejection", (err) => {
  console.log("UNHANDLED REJECTION! Shutting down service!");
  console.log(err.name, err.message);

  server.close(() => {
    process.exit(1);
  });
});
