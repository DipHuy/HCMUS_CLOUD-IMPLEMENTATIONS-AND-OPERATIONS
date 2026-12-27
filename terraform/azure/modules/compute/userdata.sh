#!/bin/bash
set -e

apt update -y
apt install -y git nginx postgresql-client curl ca-certificates gnupg

# Install Node.js 26 (NodeSource cho Debian/Ubuntu)
curl -fsSL https://deb.nodesource.com/setup_26.x | bash -
apt install -y nodejs

# install pm2
npm install -g pm2

# Clone repo
PROJECT_ROOT="/home/azureuser/app"
git clone https://github.com/DipHuy/HCMUS_CLOUD-IMPLEMENTATIONS-AND-OPERATIONS.git -b feature/create-terraform-azure $PROJECT_ROOT

# Setup ENV files (root)
cd $PROJECT_ROOT

cat <<EOF > .env
DATABASE_URL=${DATABASE_URL}
JWT_SECRET=${JWT_SECRET}
BACKEND_PORT=${BACKEND_PORT}
FRONTEND_PORT=${FRONTEND_PORT}
ADMIN_USERNAME=${ADMIN_USERNAME}
ADMIN_PASSWORD=${ADMIN_PASSWORD}
VITE_API_URL=${VITE_API_URL}
EOF

# Setup backend
cd $PROJECT_ROOT/src/backend
cat <<EOF > .env
DATABASE_URL=${DATABASE_URL}
JWT_SECRET=${JWT_SECRET}
BACKEND_PORT=${BACKEND_PORT}
ADMIN_USERNAME=${ADMIN_USERNAME}
ADMIN_PASSWORD=${ADMIN_PASSWORD}
VITE_API_URL=${VITE_API_URL}
STORAGE_ACCOUNT_NAME=${STORAGE_ACCOUNT_NAME}
AZURE_STORAGE_CONTAINER_NAME=${AZURE_STORAGE_CONTAINER_NAME}
AZURE_STORAGE_CONNECTION_STRING=${AZURE_STORAGE_CONNECTION_STRING}
CDN_ENDPOINT=${CDN_ENDPOINT}
AZURE_REGION=${AZURE_REGION}
CLOUD_PROVIDER=${CLOUD_PROVIDER}
AZURE_MANAGED_IDENTITY_ID=${AZURE_MANAGED_IDENTITY_ID}
AZURE_MANAGED_IDENTITY_CLIENT_ID=${AZURE_MANAGED_IDENTITY_CLIENT_ID}
CACHE_URL="redis://${CACHE_ENDPOINT}:${CACHE_PORT}"
EOF

npm install

# Connect database
npx prisma generate
npx prisma db push --accept-data-loss --skip-generate
node prisma/seed.js

# Start backend with pm2
pm2 delete backend || true
pm2 start src/index.js --name backend
pm2 save


# Setup frontend
cd $PROJECT_ROOT/src/frontend

cat <<EOF > .env
VITE_API_URL=${VITE_API_URL}
FRONTEND_PORT=${FRONTEND_PORT}
BACKEND_PORT=${BACKEND_PORT}
EOF

npm install
npm run build


# Setup nginx
## Add perm for nginx access dist folder
chmod 755 /home/azureuser
chmod -R 755 $PROJECT_ROOT/src/frontend/dist

## Update nginx config
sudo sed -i \
  -e 's|/usr/share/nginx/html|/home/azureuser/app/src/frontend/dist|g' \
  -e 's|http://backend:${BACKEND_PORT}|http://localhost:${BACKEND_PORT}|g' \
  $PROJECT_ROOT/src/frontend/nginx.conf

cp $PROJECT_ROOT/src/frontend/nginx.conf /etc/nginx/conf.d/ecommerce.conf

## Start nginx
systemctl enable nginx
systemctl restart nginx

echo "=== Azure VM setup completed ==="
