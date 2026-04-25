# 🚀 WebVulnScan - Quick Deployment to Render.com

## Pre-Deployment Checklist

- [ ] Code pushed to GitHub (`git push`)
- [ ] Render.com account created
- [ ] `.env.example` has all required variables listed

## 5-Minute Deployment Steps

### 1️⃣ Create PostgreSQL Database (2 min)
```bash
1. Go to https://render.com/dashboard
2. Click "New +" → "PostgreSQL"
3. Name: webvulnscan-db
4. Region: us-east (or your preference)
5. Plan: Free
6. Copy the Internal Database URL after it creates
```

**Save this:** `DATABASE_URL` from the connection string

### 2️⃣ Deploy Backend API (2 min)
```bash
1. Go to https://render.com/dashboard
2. Click "New +" → "Web Service"
3. Select your GitHub repo
4. Name: webvulnscan-api
5. Environment: Docker
6. Dockerfile path: backend/Dockerfile
7. Click "Advanced" and add Environment Variables:
   - DATABASE_URL: your-postgresql-url-here
   - JWT_SECRET: generate-a-random-32-char-string
   - ENVIRONMENT: production
   - CORS_ORIGINS: https://webvulnscan-web.onrender.com
8. Click "Create Web Service"
```

**Wait for deployment (~3-5 minutes)**

### 3️⃣ Deploy Frontend (1 min)
```bash
1. Click "New +" → "Static Site"
2. Select your GitHub repo
3. Name: webvulnscan-web
4. Publish directory: . (root)
5. Build command: (leave empty)
6. Click "Create Static Site"
```

**Wait for deployment (~1-2 minutes)**

### 4️⃣ Update Frontend Configuration
```bash
1. In your local repo, edit: assets/js/api-client.js
2. Change line with API_BASE_URL to:
   const API_BASE_URL = 'https://webvulnscan-api.onrender.com/api/v1';
3. Commit and push:
   git add assets/js/api-client.js
   git commit -m "Update API URL for Render deployment"
   git push
```

**Frontend redeploys automatically (~1 minute)**

### 5️⃣ Verify Everything Works
```bash
✅ Backend API: https://webvulnscan-api.onrender.com/api/docs
   (Should show Swagger UI)

✅ Frontend: https://webvulnscan-web.onrender.com
   (Should load the home page)

✅ Try signing up: Use the login page
```

## ✨ Your Live URLs

| Component | URL |
|-----------|-----|
| 🎨 Frontend | `https://webvulnscan-web.onrender.com` |
| 🔌 Backend API | `https://webvulnscan-api.onrender.com` |
| 📚 API Docs | `https://webvulnscan-api.onrender.com/api/docs` |

## What You Get (Free Tier)

- ✅ PostgreSQL database: **$0/month** (256 MB, 1 GB storage)
- ✅ Backend server: **$0/month** (512 MB RAM, shared CPU)
- ✅ Frontend hosting: **$0/month** (unlimited bandwidth)
- ⏱️ Note: Services sleep after 15 min inactivity (instant wake-up)

**Total Cost: $0/month** 🎉

## Troubleshooting

| Problem | Solution |
|---------|----------|
| "Failed to build Docker image" | Check `backend/Dockerfile` syntax. Are you in the backend directory? |
| "Connection refused" | Double-check `DATABASE_URL` in environment variables |
| "CORS errors" | Make sure `CORS_ORIGINS` includes your frontend URL |
| "API endpoint returns 404" | Restart the backend service (Render dashboard → Settings → Restart) |
| "Frontend shows old content" | Hard refresh (Ctrl+Shift+R) and clear cache |

## Paid Upgrades (When Ready)

- **Always-On Backend**: $7/month (no 15-min sleep)
- **PostgreSQL Professional**: $9/month (better performance)
- **Custom Domain**: Free to connect your own domain

## Support

📖 Full guide: Read `RENDER_DEPLOYMENT_GUIDE.md`
📞 Help: https://render.com/docs/

---

**Questions?** Check the status:
1. Render Dashboard → Each service
2. View logs to see what's happening
3. Backend logs: Settings → Logs
