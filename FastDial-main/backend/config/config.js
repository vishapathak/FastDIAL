/**
 * Config Loader - Loads environment variables from root .env file
 * This utility ensures all services use the same centralized configuration
 */

const path = require('path');
const dotenv = require('dotenv');

const backendEnvPath = path.resolve(__dirname, '../.env');
const rootEnvPath = path.resolve(__dirname, '../../.env');

let result = dotenv.config({ path: backendEnvPath });

if (result.error && result.error.code === 'ENOENT') {
  result = dotenv.config({ path: rootEnvPath });
}

if (result.error && result.error.code !== 'ENOENT') {
  console.error('Error loading .env file:', result.error);
}

// Log loaded configuration (without sensitive values)
const serverPort = parseInt(process.env.PORT || '3000');

const loadedConfig = {
  PORT: serverPort,
  ADMIN_PORT: process.env.ADMIN_PORT || 5173,
  VENDOR_PORT: process.env.VENDOR_PORT || 5174,
  NODE_ENV: process.env.NODE_ENV || 'production',
  DB_SERVER: process.env.DB_SERVER || 'localhost',
  DB_PORT: process.env.DB_PORT || 3306,
  DB_NAME: process.env.DB_NAME || 'fastdial',
};

console.log('Environment Configuration Loaded:', loadedConfig);

module.exports = {
  // Database
  db: {
    host: process.env.DB_SERVER || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'fastdial',
    port: parseInt(process.env.DB_PORT || '3306'),
  },

  // Server
  server: {
    port: serverPort,
    adminPort: parseInt(process.env.ADMIN_PORT || '5173'),
    vendorPort: parseInt(process.env.VENDOR_PORT || '5174'),
    nodeEnv: process.env.NODE_ENV || 'production',
  },

  // JWT
  jwt: {
    secret: process.env.JWT_SECRET || 'your_jwt_secret_key',
    expiresIn: process.env.JWT_EXPIRES_IN || '7d',
  },

  // Payment Gateway
  razorpay: {
    keyId: process.env.RAZORPAY_KEY_ID,
    keySecret: process.env.RAZORPAY_KEY_SECRET,
  },

  // AWS S3
  aws: {
    accessKeyId: process.env.AWS_ACCESS_KEY_ID,
    secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY,
    region: process.env.AWS_REGION || 'ap-south-2',
    bucketName: process.env.BUCKET_NAME,
  },

  // EC2
  ec2: {
    instanceId: process.env.EC2_INSTANCE_ID,
    region: process.env.EC2_REGION || 'ap-south-2',
  },

  // SMTP Email
  smtp: {
    host: process.env.SMTP_HOST || 'smtp.gmail.com',
    port: parseInt(process.env.SMTP_PORT || '587'),
    user: process.env.SMTP_USER,
    pass: process.env.SMTP_PASS,
  },

  // SMS Configuration
  sms: {
    id: process.env.SMS_ID,
    pass: process.env.SMS_PASS,
    email: process.env.SMS_EMAIL,
  },

  // API URLs
  api: {
    url: process.env.REACT_APP_API_URL || `http://localhost:${serverPort}/api/v1`,
    socketUrl: process.env.REACT_APP_SOCKET_URL || `http://localhost:${serverPort}`,
  },
};
