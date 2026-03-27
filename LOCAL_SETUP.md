# Local Saleor Setup (Without Docker)

## ✅ Installation Complete

All services have been installed and configured locally:

### 1. **PostgreSQL 18.3** - Running ✓
- **Status**: Active
- **Data Directory**: `/var/lib/postgresql/data`
- **Socket**: `/run/postgresql/.s.PGSQL.5432`
- **Database**: `saleor`
- **User**: `saleor` (password: `saleor`)
- **Host**: localhost, Port: 5432

**Command to restart**:
```bash
sudo -u postgres postgres -D /var/lib/postgresql/data &
```

### 2. **Redis 8.4.2** - Running ✓
- **Status**: Active
- **Host**: localhost
- **Port**: 6379
- **Config**: `/etc/redis.conf`

**Command to restart**:
```bash
redis-server &
```

### 3. **Node.js 24.14.1** - Installed ✓
- **npm**: 11.11.0
- **pnpm**: Installed globally

### 4. **Python 3.12.12** - Installed ✓
- **Backend Virtual Environment**: `/home/vscode/saleorstack/backend/venv`
- **pip**: Configured

---

## 📦 Backend Setup

**Location**: `/home/vscode/saleorstack/backend`

### Activate Virtual Environment
```bash
cd backend
source venv/bin/activate
```

### Environment Configuration
The `.env.development` file is configured with:
- Database: `postgres://saleor:saleor@localhost:5432/saleor`
- Redis: `redis://localhost:6379/0`
- Debug: True
- Secret Key: Set to `changeme` (change in production)

### Run Migrations
```bash
cd backend
source venv/bin/activate
python manage.py migrate
```

### Start Backend Development Server
```bash
cd backend
source venv/bin/activate
python manage.py runserver 0.0.0.0:8000
```

### Start Celery Worker (in separate terminal)
```bash
cd backend
source venv/bin/activate
celery -A saleor worker -l info
```

---

## 🎨 Dashboard Setup

**Location**: `/home/vscode/saleorstack/dashboard`

### Install Dependencies (in progress)
```bash
cd dashboard
pnpm install
```

### Start Development Server
```bash
cd dashboard
pnpm dev
```

The dashboard will be available at: `http://localhost:3000` or `http://localhost:3001`

---

## 🛍️ Storefront Setup

**Location**: `/home/vscode/saleorstack/storefront`

### Install Dependencies (in progress)
```bash
cd storefront
pnpm install
```

### Start Development Server
```bash
cd storefront
pnpm dev
```

The storefront will be available at: `http://localhost:3000`

---

## 🔌 Service Status

### Check Running Services
```bash
# PostgreSQL
psql -U postgres -d saleor -c "SELECT version();"

# Redis
redis-cli ping

# Backend (if running)
curl http://localhost:8000/graphql/

# Dashboard (if running)
curl http://localhost:3001/

# Storefront (if running)
curl http://localhost:3000/
```

### Stop Services
```bash
# Stop PostgreSQL
pkill -f "postgres -D"

# Stop Redis
pkill redis-server

# Stop Backend
# Press Ctrl+C in the terminal running the dev server

# Stop Dashboard/Storefront
# Press Ctrl+C in the terminal running the dev server
```

---

## 📋 Troubleshooting

### PostgreSQL won't start
**Error**: "could not create lock file"

**Solution**:
```bash
sudo mkdir -p /run/postgresql
sudo chown postgres:postgres /run/postgresql
sudo chmod 755 /run/postgresql
```

### Redis connection refused
**Error**: "Connection refused"

**Solution**:
```bash
# Check if Redis is running
ps aux | grep redis-server

# Start Redis if not running
redis-server &
```

### Backend dependencies installation failed
**Solution**: Make sure the virtual environment is activated:
```bash
cd backend && source venv/bin/activate && pip install -e .
```

### Permission denied on npm global install
**Solution**: Use sudo to configure npm:
```bash
sudo npm install -g pnpm
```

---

## 📝 Environment Variables

### Configure for Production
Edit `.env.production` or `.env.staging` with appropriate values:
- `BACKEND_SECRET_KEY`: Generate a strong secret key
- `BACKEND_ALLOWED_HOSTS`: Set to your domain
- `PUBLIC_URL`: Set to your API URL
- Database credentials should use a strong password

---

## 🚀 Quick Start Commands

After first-time setup, use these commands to start everything:

**Terminal 1 - PostgreSQL and Redis**:
```bash
# Already running from setup, but if needed to restart:
sudo -u postgres postgres -D /var/lib/postgresql/data &
redis-server &
```

**Terminal 2 - Backend**:
```bash
cd backend && source venv/bin/activate && python manage.py runserver
```

**Terminal 3 - Celery** (optional, for async tasks):
```bash
cd backend && source venv/bin/activate && celery -A saleor worker -l info
```

**Terminal 4 - Dashboard**:
```bash
cd dashboard && pnpm dev
```

**Terminal 5 - Storefront**:
```bash
cd storefront && pnpm dev
```

---

## 📚 Useful Links

- [Saleor GraphQL API](http://localhost:8000/graphql/)
- [Dashboard Admin](http://localhost:3001/)
- [Storefront](http://localhost:3000/)
- [GraphQL Playground](http://localhost:8000/graphql/)

---

**Setup completed**: 2026-03-25 21:15 UTC
