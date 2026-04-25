# Google OAuth Setup - Quick Reference

## 🎯 What You Need to Do (5 Minutes)

### 1️⃣ Get Google Client ID (2 min)
- Go to: https://console.cloud.google.com/
- New Project → Name: `ZeroThreat` → Create
- Search APIs: `Google Identity Services` → Enable
- Create Credentials → OAuth 2.0 Client ID
  - Type: **Web application**
  - Add authorized origins:
    - `http://localhost:3000`
    - `http://localhost:8000`
    - `http://127.0.0.1:5500`
  - Create → **Copy the Client ID**

### 2️⃣ Update Your Code (1 min)
**File**: `pages/login.html`

**Find Line 45:**
```html
data-client_id="YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com"
```
**Replace with your actual Client ID** (paste what you copied above)

**Find Line 124:**
```javascript
client_id: 'YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com',
```
**Replace with your actual Client ID**

### 3️⃣ Test It (2 min)
- Save file
- Open `pages/login.html`
- Click "Sign in with Google"
- Select your account
- ✅ Done!

---

## 📋 Your Client ID Will Look Like:

```
123456789012-abcdefghijklmnopqrstuvwxyzabcd.apps.googleusercontent.com
```

## ⚠️ Common Issues

| Issue | Fix |
|-------|-----|
| "invalid_client" | Did you paste your Client ID? |
| "This app isn't verified" | Click "Continue anyway" |
| Button doesn't appear | Check browser console for errors |
| "redirect_uri not whitelisted" | Add `http://localhost` origins |

---

## 📍 Authorized Origins To Add

For local development, add ALL of these:
```
http://localhost:3000
http://localhost:8000
http://localhost:8080
http://localhost:5500
http://127.0.0.1:5500
http://localhost
```

---

## 🔗 Direct Links

1. **Google Cloud Console**: https://console.cloud.google.com/
2. **Google Identity Docs**: https://developers.google.com/identity/gsi/web
3. **OAuth 2.0 Setup**: https://console.cloud.google.com/apis/credentials

---

## Questions?

If you get stuck:
1. Check the detailed guide in `GOOGLE_OAUTH_FIX.md`
2. Look at browser console (F12) for error messages
3. Verify Client ID is pasted in BOTH locations

🚀 You've got this!
