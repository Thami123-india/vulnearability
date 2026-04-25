# Fix Google Sign-In Error - Step-by-Step Guide

## ❌ The Problem
You're seeing this error:
```
The OAuth client was not found.
Error 401: invalid_client
```

This happens because the placeholder `YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com` is not a real client ID.

---

## ✅ Solution: Get a Real Google Client ID

### **Step 1: Go to Google Cloud Console**

1. Open: https://console.cloud.google.com/
2. Sign in with your Google account (use lodsivan4@gmail.com)
3. If you see a popup, click **Continue** to proceed

### **Step 2: Create a New Project**

1. At the top left, click the **Project dropdown** (shows "Select a Project")
2. Click **NEW PROJECT**
3. Project name: `ZeroThreat` (or any name you prefer)
4. Click **CREATE**
5. Wait 30 seconds for the project to be created
6. Select the new project from the dropdown

### **Step 3: Enable Google Identity Services API**

1. In the left sidebar, go to **APIs & Services** → **Library**
2. Search for: `Google Identity Services`
3. Click the top result
4. Click **ENABLE** button
5. Wait for it to enable (takes a few seconds)

### **Step 4: Create OAuth 2.0 Credentials**

1. Go to **APIs & Services** → **Credentials** (left sidebar)
2. Click **+ CREATE CREDENTIALS** at the top
3. Choose **OAuth 2.0 Client IDs**
4. If asked to configure OAuth consent screen:
   - Click **CONFIGURE CONSENT SCREEN**
   - Select **External** (not Internal)
   - Click **CREATE**
   - Fill in:
     - **App name**: `ZeroThreat`
     - **User support email**: `lodsivan4@gmail.com`
     - **Developer contact email**: `lodsivan4@gmail.com`
   - Click **SAVE AND CONTINUE**
   - On "Scopes" page, just click **SAVE AND CONTINUE** (no scopes needed)
   - On "Test users" page, click **ADD USERS** and add `lodsivan4@gmail.com`
   - Click **SAVE AND CONTINUE**
   - Review and click **BACK TO DASHBOARD**

5. Now click **+ CREATE CREDENTIALS** → **OAuth 2.0 Client IDs** again
6. Application type: **Web application**
7. Name: `ZeroThreat Web App`
8. Under **Authorized JavaScript origins**, click **ADD URI** and add:
   - `http://localhost:3000`
   - `http://localhost:8001`
   - `http://localhost:8000`
   - `http://127.0.0.1:5500` (Live Server)
   - Your production domain (e.g., `https://zerothreat.com`)

9. Click **CREATE**
10. You'll see a popup with your **Client ID** - **COPY THIS**

---

## 🔧 Step 5: Update Your Code

The Client ID looks like: `XXXXXXX-YYYYYYYY.apps.googleusercontent.com`

**Update `pages/login.html` in TWO places:**

### **Location 1: Line ~45** (data-client_id)
Find this:
```html
<div id="g_id_onload" 
     data-client_id="YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com"
```

Replace with:
```html
<div id="g_id_onload" 
     data-client_id="YOUR_REAL_CLIENT_ID_HERE.apps.googleusercontent.com"
```

### **Location 2: Line ~124** (javascript client_id)
Find this:
```javascript
google.accounts.id.initialize({
  client_id: 'YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com',
```

Replace with:
```javascript
google.accounts.id.initialize({
  client_id: 'YOUR_REAL_CLIENT_ID_HERE.apps.googleusercontent.com',
```

---

## 🧪 Test It!

1. Save the file
2. Open `pages/login.html` in your browser
3. Click **"Sign in with Google"** button
4. You should see the Google account selector popup
5. Select `lodsivan4@gmail.com`
6. Click **Continue**
7. ✅ You should be signed in!

---

## 🆘 If You Still Get Errors

### Error: "The redirect URI is not whitelisted"
**Solution**: Add more localhost origins in Google Cloud:
- Right-click → Create new credentials again
- Add these authorized URIs:
  - `http://localhost`
  - `http://localhost:5500`
  - `http://localhost:8080`

### Error: "This app isn't verified"
**Solution**: Click **"Continue anyway"** during testing (shows for unverified apps)

### Error: "Consent screen has not been configured"
**Solution**: Go back to Step 4 and configure the OAuth consent screen

---

## 📝 Quick Checklist

Make sure you've completed:
- ✅ Created new Google Cloud Project
- ✅ Enabled Google Identity Services API
- ✅ Created OAuth 2.0 credentials (Web application)
- ✅ Added `http://localhost:*` to authorized origins
- ✅ Copied the Client ID
- ✅ Updated both locations in `pages/login.html`
- ✅ Added `lodsivan4@gmail.com` as test user

---

## 🎯 For Production

When deploying to production, update the Google Cloud credentials with:
```
Authorized JavaScript origins:
- https://yourdomain.com
- https://www.yourdomain.com

Authorized redirect URIs:
- https://yourdomain.com/pages/login.html
```

---

## 🔐 Security Notes

✅ Your Client ID is public (it's meant to be in frontend code)
✅ Never share your Client Secret in frontend code (we don't use it)
✅ The OAuth token is securely handled by Google's servers
✅ Always use HTTPS in production

---

## 💡 Alternative: Demo Mode

If you want to skip OAuth setup temporarily, you can use the fallback demo button. But for real testing, follow the guide above!

Good luck! 🚀
