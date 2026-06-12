#!/bin/bash
# Setup script to configure environment variables for all services
# This script creates .env.local files in frontend directories that load from root .env

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Setting up environment configuration for FastDial..."
echo ""

# Create .env.local for admin_frontend
echo "Creating .env.local for admin_frontend..."
cat > "$PROJECT_ROOT/admin_frontend/.env.local" << 'EOF'
# This file is auto-generated. Edit the root .env file instead.
VITE_API_URL=http://localhost:5000/api/v1
VITE_SOCKET_URL=http://localhost:5000
EOF

# Create .env.local for user_vendor_frontend
echo "Creating .env.local for user_vendor_frontend..."
cat > "$PROJECT_ROOT/user_vendor_frontend/.env.local" << 'EOF'
# This file is auto-generated. Edit the root .env file instead.
VITE_API_URL=http://localhost:5000/api/v1
VITE_SOCKET_URL=http://localhost:5000
EOF

echo "✓ Environment files created successfully!"
echo ""
echo "Next steps:"
echo "1. Copy .env.example to .env in the root directory"
echo "2. Update .env with your actual values"
echo "3. Run START_PROJECT.bat to start all services"
