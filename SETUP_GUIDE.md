"""
Installation & Setup Guide for WebVulnScan

This guide covers complete setup for development and production.
"""

# =============================================================================
# COMPLETE SETUP GUIDE
# =============================================================================

## 1. PREREQUISITES

### System Requirements
- Python 3.11+ (Backend)
- Node.js 18+ (Frontend React)
- PostgreSQL 13+ (Database)
- Redis 6+ (Cache)
- Docker & Docker Compose (Recommended)

### Recommended Hardware
- CPU: 2+ cores
- RAM: 4GB minimum, 8GB recommended
- Disk: 20GB free space

---

## 2. QUICK START (RECOMMENDED - Docker Compose)

### Step 1: Clone and Navigate
```bash
cd /path/to/intern
```

### Step 2: Configure Environment
```bash
cd backend
cp .env.example .env
# Edit .env if needed (default values work for Docker)
cd ..
```

### Step 3: Start Everything with Docker
```bash
cd backend
docker-compose up -d
```

This brings up:
- PostgreSQL at `localhost:5432`
- Redis at `localhost:6379`
- FastAPI Backend at `http://localhost:8000`
- Nginx Reverse Proxy at `http://localhost` (HTTPS at 443)

### Step 4: Access the Services
- **API Documentation**: http://localhost:8000/api/docs
- **Health Check**: http://localhost:8000/health
- **Frontend**: Open `pages/index.html` in browser or serve with:
  ```bash
  python -m http.server 8001
  # Then visit http://localhost:8001
  ```

### Step 5: Test API
```bash
# Register
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "username": "testuser",
    "password": "TestPassword123"
  }'

# Login
curl -X POST http://localhost:8000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "TestPassword123"
  }'

# Use returned token in subsequent requests
```

---

## 3. MANUAL SETUP (Development)

### Backend Setup

#### Step 1: Install Python Dependencies
```bash
cd backend
python -m venv venv

# Activate virtual environment
# On Windows:
venv\Scripts\activate
# On macOS/Linux:
source venv/bin/activate

pip install -r requirements.txt
```

#### Step 2: PostgreSQL Installation

**On Windows:**
```bash
# Download from https://www.postgresql.org/download/windows/
# Or use Chocolatey:
choco install postgresql
```

**On macOS:**
```bash
brew install postgresql@15
brew services start postgresql@15
```

**On Linux (Ubuntu/Debian):**
```bash
sudo apt-get update
sudo apt-get install postgresql postgresql-contrib
sudo systemctl start postgresql
```

#### Step 3: Create Database and User
```bash
# Open PostgreSQL console
psql -U postgres

# In psql:
CREATE USER westvulnscan PASSWORD 'secure_password';
CREATE DATABASE westvulnscan OWNER westvulnscan;
\q
```

#### Step 4: Configure Backend
```bash
cd backend
cp .env.example .env

# Edit .env
nano .env  # or use your editor

# Set:
# DATABASE_URL=postgresql://westvulnscan:secure_password@localhost:5432/westvulnscan
# DEBUG=True (for development)
```

#### Step 5: Initialize Database
```bash
# Python will create tables on first run via SQLAlchemy
# OR use Alembic migrations:
alembic upgrade head
```

#### Step 6: Start Backend Server
```bash
uvicorn app.main:app --reload
# Backend will be available at http://localhost:8000
```

### Redis Installation (Optional but recommended)

**On Windows:**
```bash
# Using Windows Subsystem for Linux (WSL):
wsl
sudo apt-get update
sudo apt-get install redis-server
redis-server
```

**On macOS:**
```bash
brew install redis
brew services start redis
```

**On Linux:**
```bash
sudo apt-get install redis-server
sudo systemctl start redis-server
```

### Frontend Setup

#### Option A: Static HTML (Current)
```bash
# Navigate to project root
cd /path/to/intern

# Serve with Python
python -m http.server 8001

# Open http://localhost:8001
```

#### Option B: React Migration (Future)
```bash
# Create React app
npx create-react-app frontend --template typescript

cd frontend
npm install

# Add dependencies
npm install antd recharts axios @tanstack/react-query zustand

# Start development server
npm start
# Opens at http://localhost:3000
```

---

## 4. PRODUCTION DEPLOYMENT

### Docker Compose Production

#### Step 1: Generate SSL Certificates
```bash
# Self-signed (for testing):
mkdir -p backend/ssl
openssl req -x509 -newkey rsa:4096 -nodes \
  -out backend/ssl/cert.pem -keyout backend/ssl/key.pem -days 365

# Let's Encrypt (recommended):
certbot certonly --standalone -d your-domain.com
```

#### Step 2: Update Environment
```bash
cd backend
# Edit .env:
# - Change SECRET_KEY to random string
# - Set DEBUG=False
# - Update CORS_ORIGINS to your domain
# - Update DATABASE_URL password
```

#### Step 3: Deploy with Docker
```bash
cd backend

# Build and push (if using registry):
docker-compose build
docker push your-registry/westvulnscan-api:latest

# Deploy:
docker-compose up -d
```

#### Step 4: Verify Deployment
```bash
# Check services
docker-compose ps

# View logs
docker-compose logs -f backend

# Test health
curl -k https://your-domain.com/health
```

### Manual Production Setup

#### Step 1: System Preparation
```bash
# Update system
sudo apt-get update && sudo apt-get upgrade -y

# Install dependencies
sudo apt-get install -y \
  python3.11 python3.11-venv \
  postgresql postgresql-contrib \
  nginx \
  redis-server \
  certbot python3-certbot-nginx
```

#### Step 2: Create Application User
```bash
sudo useradd -m -s /bin/bash westvulnscan
sudo su - westvulnscan
```

#### Step 3: Setup Backend
```bash
git clone /path/to/repo
cd repo/backend

python3.11 -m venv venv
source venv/bin/activate

pip install -r requirements.txt

# Update .env for production
cp .env.example .env
nano .env  # Set production values

# Initialize database
python -m alembic upgrade head
```

#### Step 4: Create Systemd Service
```bash
# Create /etc/systemd/system/westvulnscan.service
sudo tee /etc/systemd/system/westvulnscan.service > /dev/null <<EOF
[Unit]
Description=WebVulnScan Backend
After=network.target postgresql.service redis-server.service

[Service]
Type=notify
User=westvulnscan
WorkingDirectory=/home/westvulnscan/repo/backend
ExecStart=/home/westvulnscan/repo/backend/venv/bin/uvicorn \
  app.main:app --host 0.0.0.0 --port 8000

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable westvulnscan
sudo systemctl start westvulnscan
```

#### Step 5: Configure Nginx
```bash
# Copy nginx config
sudo cp /home/westvulnscan/repo/backend/nginx.conf /etc/nginx/nginx.conf

# Test configuration
sudo nginx -t

# Restart Nginx
sudo systemctl restart nginx
```

#### Step 6: Setup HTTPS
```bash
sudo certbot --nginx -d your-domain.com
```

---

## 5. VERIFICATION

### Test Backend Health
```bash
curl http://localhost:8000/health
# Expected: { "status": "healthy", "app": "WebVulnScan" }
```

### Test API Documentation
```bash
# Open in browser:
http://localhost:8000/api/docs
```

### Run Tests
```bash
cd backend
pytest tests/ -v
```

### Check Database
```bash
psql -U westvulnscan -d westvulnscan

# In psql:
\dt  # List tables
SELECT COUNT(*) FROM users;
\q
```

---

## 6. COMMON ISSUES

### Issue: "Port already in use"
```bash
# Find process using port 8000
lsof -i :8000

# Kill process
kill -9 <PID>

# Or use different port
uvicorn app.main:app --port 8001
```

### Issue: "PostgreSQL connection refused"
```bash
# Check if PostgreSQL is running
sudo systemctl status postgresql

# Start it
sudo systemctl start postgresql

# Check default password
sudo -u postgres psql
```

### Issue: "Redis connection refused"
```bash
# Check if Redis is running
redis-cli ping  # Should return "PONG"

# Start Redis
redis-server

# Or via service
sudo systemctl start redis-server
```

### Issue: "Secret key error"
```bash
# Generate new secret key
python -c "import secrets; print(secrets.token_urlsafe(32))"

# Add to .env as SECRET_KEY
```

---

## 7. UPDATING & MAINTENANCE

### Update Dependencies
```bash
cd backend
pip install --upgrade pip setuptools wheel
pip install -r requirements.txt --upgrade
```

### Database Backup
```bash
# Backup
pg_dump westvulnscan > backup-$(date +%Y%m%d).sql

# Restore
psql westvulnscan < backup-20240115.sql
```

### Clear Cache
```bash
redis-cli FLUSHALL
```

---

## 8. NEXT STEPS

1. **Create first scan**: Visit frontend and create target
2. **Monitor logs**: `docker-compose logs -f backend`
3. **Review API docs**: http://localhost:8000/api/docs
4. **Run tests**: `pytest tests/`
5. **Scale up**: Modify `docker-compose.yml` for multiple workers

---

## 📞 Support

For issues or questions:
1. Check logs: `docker-compose logs`
2. Review error messages in browser console
3. Check `.env` configuration
4. Verify database connectivity
5. Create GitHub issue with error details

---

**Happy Scanning! 🔍🛡️**
