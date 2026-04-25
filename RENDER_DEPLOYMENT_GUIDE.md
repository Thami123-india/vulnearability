# WebVulnScan - Render.com Deployment Guide

## Overview
This guide walks you through deploying WebVulnScan to Render.com with a managed PostgreSQL database and automatic deployments.

## Prerequisites
- GitHub account with this project repository pushed to it
- Render.com account (free tier works)
- PostgreSQL managed by Render (no Docker-based database needed)

## Step 1: Create a GitHub Repository

If you haven't already:
```bash
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/YOUR_USERNAME/webvulnscan.git
git push -u origin main
```

## Step 2: Create a Render Account
1. Go to [render.com](https://render.com)
2. Sign up with GitHub (easier for CI/CD integration)
3. Create a free account

## Step 3: Deploy PostgreSQL Database

1. In Render Dashboard, click **New +** → **PostgreSQL**
2. Configure:
   - **Name**: `webvulnscan-db`
   - **Database**: `webvulnscan`
   - **User**: `postgres`
   - **Password**: (auto-generated, save it)
   - **Region**: Same as your app (e.g., `us-east`)
   - **Plan**: Free tier ($0/month)
3. Click **Create Database**
4. Wait for creation (~2-3 minutes)
5. Copy the **Internal Database URL** (looks like `postgresql://user:password@host:port/dbname`)

## Step 4: Deploy the Backend

### Option A: Using render.yaml (Recommended)

Your `render.yaml` is already configured. Just push it:

```bash
git add render.yaml
git commit -m "Add Render deployment config"
git push
```

Then in Render Dashboard:
1. Click **New +** → **Web Service**
2. Select your GitHub repository
3. Configure:
   - **Name**: `webvulnscan-api`
   - **Environment**: `Docker`
   - **Branch**: `main`
   - **Build Command**: (auto from Dockerfile)
   - **Start Command**: `gunicorn app.main:app --workers 4 --worker-class uvicorn.workers.UvicornWorker --bind 0.0.0.0:8000`
4. Scroll to **Environment**: Add these variables:
   ```
   DATABASE_URL = postgresql://postgres:PASSWORD@YOUR_DB_HOST:5432/webvulnscan
   REDIS_URL = redis://localhost:6379
   JWT_SECRET = generate-a-random-string-here
   ENVIRONMENT = production
   ```
   Replace `PASSWORD` and `YOUR_DB_HOST` from your PostgreSQL connection

5. Click **Create Web Service**

### Option B: Manual Configuration (if render.yaml not detected)

1. Click **New +** → **Web Service**
2. Select your GitHub repo
3. Set:
   - **Name**: `webvulnscan-api`
   - **Environment**: Docker
   - **Dockerfile**: `backend/Dockerfile`
   - **Build Command**: (blank - uses Dockerfile)
   - **Start Command**: `gunicorn app.main:app --workers 4 --worker-class uvicorn.workers.UvicornWorker --bind 0.0.0.0:8000`

## Step 5: Deploy the Frontend (Static Files)

1. Click **New +** → **Static Site**
2. Select your GitHub repository
3. Configure:
   - **Name**: `webvulnscan-web`
   - **Build Command**: (blank)
   - **Publish Directory**: `.` (root directory)
4. Click **Create Static Site**

Your frontend will be available at: `https://webvulnscan-web.onrender.com`

## Step 6: Configure Environment Variables

For the FastAPI backend service:

**Critical Variables:**
```
DATABASE_URL=postgresql://postgres:PASSWORD@hostname:5432/webvulnscan
JWT_SECRET=your-super-secret-key-here-minimum-32-chars
ENVIRONMENT=production
CORS_ORIGINS=https://webvulnscan-web.onrender.com
```

**Optional Variables:**
```
REDIS_URL=redis://redis:6379/0
LOG_LEVEL=info
MAX_SCAN_TARGETS=10
```

## Step 7: Update Frontend API Client

Update `assets/js/api-client.js` with your backend URL:

```javascript
const API_BASE_URL = 'https://webvulnscan-api.onrender.com/api/v1';
```

Redeploy the frontend after this change.

## Step 8: Initialize Database

After the backend deploys for the first time:

1. Go to your backend service dashboard on Render
2. Click **Shell** (in the top right)
3. Run:
   ```bash
   python -m alembic upgrade head
   ```
   Or if using SQLAlchemy auto-create:
   ```bash
   python -c "from app.models.database import Base, engine; Base.metadata.create_all(bind=engine)"
   ```

## Step 9: Verify Deployment

1. **Backend API**: `https://webvulnscan-api.onrender.com/api/docs`
   - Should show Swagger UI with all endpoints
   - Try creating an account: POST `/api/v1/auth/register`

2. **Frontend**: `https://webvulnscan-web.onrender.com`
   - Should load the homepage
   - API client should connect to the backend URL

## Monitoring & Logs

- **View Logs**: Service Dashboard → **Logs** tab
- **Monitor Performance**: Render Dashboard → **Metrics**
- **Check Status**: All services should show "Live" (green)

## Cost Breakdown

- **PostgreSQL (Free)**: $0/month
  - 256 MB RAM, 1 GB storage
  - Good for testing/small deployments
  - Sleeps after 15 min inactivity

- **Backend Web Service (Free)**: $0/month
  - Shared CPU, 512 MB RAM
  - Spins down after 15 min inactivity
  - 750 compute hours/month free

- **Frontend Static Site (Free)**: $0/month
  - Unlimited bandwidth
  - Always active

**Total: $0/month** (on free tier!)

## Upgrade Options

To remove the 15-minute sleep on free tier:
- **Individual Service**: $7/month starts a Always-On instance
- **PostgreSQL Professional**: $9/month for better performance

## Troubleshooting

### "Failed to build Docker image"
- Check `backend/Dockerfile` syntax
- Ensure `requirements.txt` is in the backend directory
- View full logs in Render dashboard

### "Connection refused to database"
- Verify `DATABASE_URL` is correctly set
- Check PostgreSQL service is in "Live" state
- Try copying the connection string directly from Render PostgreSQL dashboard

### "API calls return CORS errors"
- Update `CORS_ORIGINS` environment variable
- Include both frontend and any testing URLs
- Example: `https://webvulnscan-web.onrender.com,https://localhost:3000`

### "Frontend can't connect to backend"
- Update `API_BASE_URL` in `assets/js/api-client.js`
- Clear browser cache
- Check Network tab in DevTools to see actual requests

## Next Steps

1. ✅ Deploy backend and frontend
2. Test all endpoints via Swagger: `https://webvulnscan-api.onrender.com/api/docs`
3. Test frontend at: `https://webvulnscan-web.onrender.com`
4. Upgrade to paid tier when ready for Always-On instances
5. Add a custom domain in Render settings (point CNAME to onrender.com)

## Support

For issues:
1. Check Render status page: https://status.render.com
2. View service logs for error details
3. Check GitHub repository for code issues
4. Render support: https://render.com/docs/

---

**Your Deployed URLs** (once configured):
- 🎨 **Frontend**: https://webvulnscan-web.onrender.com
- 🔌 **API**: https://webvulnscan-api.onrender.com
- 📚 **API Docs**: https://webvulnscan-api.onrender.com/api/docs
