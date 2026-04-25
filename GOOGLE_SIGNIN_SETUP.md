# Google Sign-In Setup Guide for WebVulnScan

## Overview

Your login page now supports **Google Sign-In** using Google Identity Services (the modern OAuth 2.0 approach). When users click "Sign in with Google," they'll see Google's official sign-in interface.

## How It Works

1. **User clicks** "Sign in with Google" button
2. **Google popup opens** showing available Google accounts
3. **User selects account** and clicks "Continue"
4. **Credentials verified** and user is automatically logged in
5. **Dashboard displays** user's name, email, and profile picture

---

## Setup Instructions

### Step 1: Create Google Cloud Project

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project:
   - Click "Select a Project" → "NEW PROJECT"
   - Name: "WebVulnScan"
   - Click "CREATE"
3. Wait for project to be created

### Step 2: Enable Google Identity API

1. In Cloud Console, go to **APIs & Services > Library**
2. Search for "Google Identity Services"
3. Click it and press **ENABLE**

### Step 3: Create OAuth 2.0 Credentials

1. Go to **APIs & Services > Credentials**
2. Click **+ CREATE CREDENTIALS** → **OAuth 2.0 Client IDs**
3. You'll see "You need to create an OAuth 2.0 Client ID"
4. Click **CREATE OAUTH CLIENT ID**
5. Select **"Web application"** as application type
6. Under "Authorized JavaScript origins," add:
   ```
   http://localhost:3000
   http://localhost:8001
   http://localhost:8000
   https://your-domain.com
   ```
7. Click **CREATE**

### Step 4: Copy Your Client ID

1. You'll see your OAuth 2.0 Client ID (looks like: `xxx.apps.googleusercontent.com`)
2. **Copy this Client ID**

### Step 5: Update Your Code

Open `pages/login.html` and replace both occurrences of:
```
YOUR_GOOGLE_CLIENT_ID
```

With your actual Client ID from Step 4.

**Two places to update:**
1. Line with `data-client_id="YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com"`
2. Line with `client_id: 'YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com'`

Example:
```javascript
// Before
client_id: 'YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com',

// After
client_id: '123456789-abc123def456.apps.googleusercontent.com',
```

### Step 6: Test It

1. Open `login.html` in your browser
2. You should see a native **"Sign in with Google"** button
3. Click it - Google account selection popup appears
4. Select your Google account
5. Click "Continue"
6. You're automatically signed in and redirected to home page! ✓

---

## Features Enabled

When users sign in with Google:

✅ **Automatic sign-in** - No password needed
✅ **Google account security** - Uses Google's 2FA/security
✅ **Profile info** - Auto-fetches name, email, profile picture
✅ **One-click experience** - Seamless authentication flow
✅ **Session persistence** - Stored in localStorage
✅ **Works offline** - Session data persists locally

---

## How the Code Works

### The flow:

1. **HTML Element** (renders Google button)
   ```html
   <div id="g_id_onload" ...></div>
   <div id="g_id_signin" ...></div>
   ```

2. **Page Load** (initializes Google Sign-In)
   ```javascript
   google.accounts.id.initialize({...})
   google.accounts.id.renderButton(...)
   ```

3. **User Signs In** (callback triggered)
   ```javascript
   handleGoogleSignIn(response) {
     // Parse JWT token
     // Extract user data
     // Store in localStorage
     // Redirect to dashboard
   }
   ```

4. **JWT Token Processing**
   ```javascript
   parseJwt(token) {
     // Decodes Google's JWT token
     // Extracts: email, name, picture, aud, iat, etc.
   }
   ```

5. **Data Storage**
   ```javascript
   localStorage.setItem('zerothreat_user', JSON.stringify({
     email: 'user@gmail.com',
     name: 'User Name',
     picture: 'https://...',
     provider: 'google',
     googleIdToken: 'token...',
     loginTime: '2024-01-15T10:30:00Z'
   }))
   ```

---

## Production Checklist

- [ ] Replace `YOUR_GOOGLE_CLIENT_ID` with actual Client ID
- [ ] Add your production domain to "Authorized JavaScript origins"
- [ ] Enable HTTPS on production
- [ ] Test sign-in on all target domains
- [ ] Set up backend to verify JWT tokens (optional)
- [ ] Add token refresh logic for long sessions
- [ ] Monitor authentication logs in Google Cloud Console

---

## Fallback: Demo Mode

If Google Sign-In doesn't load (network issues, etc.), users can still use:

- The **"Continue with GitHub (Demo)"** button for testing
- The **email/password login** with role selection
- Mock data is used for demo purposes

To test the fallback:
1. Disconnect internet or inspect network
2. See the fallback button appear
3. Click it to test without Google connection

---

## Backend Integration (Optional)

To verify tokens on your backend:

```python
# backend/app/routes/auth.py
from jose import jwt
from google.auth.transport import requests
from google.oauth2 import id_token

def verify_google_token(token):
    """Verify Google JWT token"""
    try:
        # Verify token signature with Google's public keys
        idinfo = id_token.verify_oauth2_token(
            token, 
            requests.Request(), 
            GOOGLE_CLIENT_ID
        )
        
        # Token is valid
        user_email = idinfo['email']
        user_name = idinfo['name']
        user_picture = idinfo['picture']
        
        # Store in your database
        return idinfo
    except ValueError:
        # Invalid token
        return None
```

---

## Troubleshooting

### Issue: "Authorization failed" or "Cookies are disabled"
- **Solution**: Make sure cookies are enabled in browser settings

### Issue: "Sign-in button not appearing"
- **Solution**: 
  - Check browser console for errors
  - Verify `YOUR_GOOGLE_CLIENT_ID` is correct
  - Check that JSOrigins are configured in Google Cloud

### Issue: "Invalid Client ID"
- **Solution**:
  - Copy Client ID again from Google Cloud Console
  - Make sure you copied the ENTIRE ID
  - No extra spaces or characters

### Issue: "Cannot sign through Google"
- **Solution**:
  - It might be loading the fallback (demo mode)
  - Check network tab in DevTools
  - Verify internet connection
  - Try refreshing the page

### Issue: "Popup blocked"
- **Solution**:
  - Browser may have blocked popup
  - Add your domain to popup exceptions
  - Try disabling popup blocker temporarily

---

## User Experience Flow

```
User visits login.html
         ↓
Sees native Google Sign-In button
         ↓
Clicks button → Google popup opens
         ↓
Sees their Google accounts list
         ↓
Selects account
         ↓
Clicks "Continue" button
         ↓
Google verifies their credentials
         ↓
JWT token sent back to app
         ↓
App stores user data in localStorage
         ↓
User redirected to home page
         ↓
Dashboard shows: "Welcome, [Name]!"
```

---

## Security Notes

✅ **Token Security**
- Google's JWT tokens are cryptographically signed
- Tokens expire (default 1 hour)
- Tokens are stored in localStorage securely
- HttpOnly cookies in production recommended

✅ **HTTPS Required (Production)**
- Always use HTTPS in production
- Sign-in may not work over plain HTTP

✅ **CORS Handling**
- JavaScript origins must be whitelisted in Google Cloud
- Prevents unauthorized domains from using your credentials

---

## Testing with Different Accounts

1. Sign out of your Google account (or use incognito)
2. Open login.html
3. Click "Sign in with Google"
4. Create a test Google account or use development account
5. Test login/logout cycle

---

## Next Steps

1. **Get your Google Client ID** (Steps 1-4 above)
2. **Update pages/login.html** with your Client ID
3. **Test in browser** - should see native Google button
4. **Test sign-in flow** - verify redirects to home with user data
5. **Check localStorage** - verify `zerothreat_user` contains profile

---

## References

- [Google Identity Services Documentation](https://developers.google.com/identity/gsi/web)
- [Google Cloud Console](https://console.cloud.google.com/)
- [OAuth 2.0 Setup Guide](https://developers.google.com/identity/protocols/oauth2)

---

**Questions?** Check the [Google Identity Services Docs](https://developers.google.com/identity/gsi/web) or test in browser console.

Happy authenticating! 🔐
