# Deployment Guide - WebVulnScan

Your project is now packaged and ready to deploy!

## 📦 What's Included
- **webvulnscan-project.zip** - Complete project files
- **vercel.json** - Vercel deployment config
- **netlify.toml** - Netlify deployment config

---

## 🚀 Deploy to Vercel

### Step 1: Prepare
1. Extract `webvulnscan-project.zip`
2. Go to [vercel.com](https://vercel.com)
3. Sign up/Login with GitHub, GitLab, or Bitbucket

### Step 2: Import Project
1. Click **"Add New"** → **"Project"**
2. Select **"Import Git Repository"**
3. Paste your Git repo URL or upload the extracted folder
4. Click **"Import"**

### Step 3: Configure
- **Framework Preset**: Other (Static)
- **Build Command**: Leave empty
- **Output Directory**: `.` (current folder)

### Step 4: Environment Variables
Add in Vercel Dashboard (Settings → Environment Variables):
```
VITE_API_BASE_URL=https://your-backend-api.com
```

### Step 5: Deploy
Click **"Deploy"** - Done! 🎉

**Your site URL**: `https://your-project.vercel.app`

---

## 🚀 Deploy to Netlify

### Step 1: Prepare
1. Extract `webvulnscan-project.zip`
2. Go to [netlify.com](https://netlify.com)
3. Sign up/Login with GitHub, GitLab, or Bitbucket

### Step 2: Import Project
1. Click **"Add new site"** → **"Import an existing project"**
2. Connect your Git provider
3. Select the repository
4. Click **"Deploy site"**

### Step 3: Configure
- **Build command**: Leave empty
- **Publish directory**: `.` (current folder)

### Step 4: Environment Variables
1. Go to **Site settings** → **Build & deploy** → **Environment**
2. Add:
   ```
   VITE_API_BASE_URL=https://your-backend-api.com
   ```

### Step 5: Deploy
Netlify auto-deploys on Git push! 🎉

**Your site URL**: `https://your-project.netlify.app`

---

## ⚠️ Important: Backend API

Your **FastAPI backend** must be deployed separately:

### Option 1: Railway (Recommended)
1. Go to [railway.app](https://railway.app)
2. Click **"New Project"** → **"Deploy from GitHub"**
3. Select your repo with `/backend` folder
4. Add PostgreSQL + Redis services
5. Set `DATABASE_URL` environment variable
6. Deploy!

Backend URL: `https://your-app.railway.app`

### Option 2: Render
1. Go to [render.com](https://render.com)
2. Click **"New +"** → **"Web Service"**
3. Connect GitHub repo
4. Set start command: `python -m uvicorn app.main:app --host 0.0.0.0 --port 8000`
5. Add environment variables
6. Deploy!

### Option 3: Heroku
```bash
heroku create your-app-name
heroku config:set DATABASE_URL=postgresql://...
git push heroku main
```

---

## 🔗 Update API Endpoint

After deploying backend, update frontend:

### For Vercel/Netlify
1. Open **Project Settings** → **Environment Variables**
2. Set: `VITE_API_BASE_URL=https://your-backend-domain.com`
3. Redeploy

### In Code (if needed)
Edit `assets/js/api-client.js`:
```javascript
const API_BASE_URL = process.env.VITE_API_BASE_URL || 'https://localhost:8000';
```

---

## ✅ Deployment Checklist

- [ ] Extract zip file
- [ ] Choose hosting platform (Vercel/Netlify)
- [ ] Connect Git repository
- [ ] Deploy frontend
- [ ] Deploy backend separately
- [ ] Set environment variables
- [ ] Update API_BASE_URL in frontend
- [ ] Test API connectivity
- [ ] Configure custom domain (optional)

---

## 🐛 Troubleshooting

**Frontend shows "Cannot reach API"**
→ Check `VITE_API_BASE_URL` environment variable is correct

**Build fails on Vercel**
→ Remove build command, set output directory to `.`

**CORS errors**
→ Backend must have proper CORS headers (configured in `nginx.conf`)

**Database connection error**
→ Verify `DATABASE_URL` is set in backend environment

---

## 📞 Need Help?

- Vercel Docs: https://vercel.com/docs
- Netlify Docs: https://docs.netlify.com
- Railway Docs: https://docs.railway.app
- FastAPI Deployment: https://fastapi.tiangolo.com/deployment/

---

**Your project is ready to go live!** 🚀
