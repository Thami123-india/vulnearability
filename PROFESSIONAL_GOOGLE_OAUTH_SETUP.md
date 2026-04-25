# Get Professional Google OAuth Client ID - Step by Step

## 💼 Professional Setup (Real Google OAuth)

Follow these exact steps to get a legitimate Google Client ID:

---

## **Step 1: Go to Google Cloud Console**

1. Open: **https://console.cloud.google.com/**
2. Sign in with **lodsivan4@gmail.com**

---

## **Step 2: Create a New Project**

1. Click the **Project dropdown** at the top (shows "Select a Project")
2. Click **NEW PROJECT**
3. Fill in:
   - **Project name**: `ZeroThreat`
   - **Organization**: Leave blank (or select if available)
4. Click **CREATE**
5. ⏳ Wait 1-2 minutes for project creation
6. Click the **Projects dropdown** and select your new **ZeroThreat** project

---

## **Step 3: Enable Google Identity Services API**

1. In the left sidebar, click **APIs & Services** → **Library**
2. Search: `Google Identity Services`
3. Click the **first result** (Google Identity Services)
4. Click **ENABLE** button (blue button at top)
5. ⏳ Wait for it to enable (shows green checkmark)

---

## **Step 4: Configure OAuth Consent Screen** (Important!)

1. Click **APIs & Services** → **OAuth consent screen** (left sidebar)
2. Select **External** (not Internal)
3. Click **CREATE**
4. Fill in the form:
   - **App name**: `ZeroThreat`
   - **User support email**: `lodsivan4@gmail.com`
   - **Developer contact email**: `lodsivan4@gmail.com`
5. Click **SAVE AND CONTINUE**
6. **Scopes page** → Just click **SAVE AND CONTINUE** (skip scopes)
7. **Test users page** → Click **ADD USERS**
   - Add: `lodsivan4@gmail.com`
   - Click **ADD**
8. Click **SAVE AND CONTINUE**
9. Review → Click **BACK TO DASHBOARD**

---

## **Step 5: Create OAuth 2.0 Client Credentials**

1. Click **APIs & Services** → **Credentials** (left sidebar)
2. Click **+ CREATE CREDENTIALS** (blue button at top)
3. Choose **OAuth 2.0 Client IDs**
4. Application type: Select **Web application**
5. Name: `ZeroThreat Web App`
6. Under **Authorized JavaScript origins**, click **ADD URI** and add:
   ```
   http://localhost:3000
   http://localhost:8000
   http://localhost:8080
   http://localhost:5500
   http://127.0.0.1:5500
   http://localhost
   ```
7. Under **Authorized redirect URIs**, click **ADD URI** and add:
   ```
   http://localhost:3000/pages/login.html
   http://localhost:8000/pages/login.html
   ```
8. Click **CREATE**

---

## **Step 6: Copy Your Client ID**

✅ A popup will appear showing:
- **Client ID**: ⬅️ **COPY THIS!** (looks like: `123456789012-abcdefghijklmnopqrstuvwxyzabcd.apps.googleusercontent.com`)
- Client Secret: (ignore for frontend)

**Save your Client ID somewhere safe!**

---

## **Step 7: Update Your Code**

Now you have a real Client ID. Replace it in `pages/login.html`:

### Find and Replace (2 locations):

**Location 1 - Line ~45:**
```html
data-client_id="YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com"
```
Replace `YOUR_GOOGLE_CLIENT_ID` with your actual ID

**Location 2 - Line ~230:**
```javascript
client_id: 'YOUR_GOOGLE_CLIENT_ID.apps.googleusercontent.com',
```
Replace `YOUR_GOOGLE_CLIENT_ID` with your actual ID

---

## **Step 8: Test Your Professional Setup**

1. Save the file
2. Open `pages/login.html` in browser
3. Click **"Sign in with Google"**
4. You'll see Google's official account selector (not our mock)
5. Select `lodsivan4@gmail.com`
6. Click **Continue**
7. ✅ You're signed in with real Google OAuth!

---

## 🎯 Your Professional Google Client ID Format

It will look like:
```
123456789012-a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6.apps.googleusercontent.com
```

---

## ✅ Checklist

- [ ] Opened Google Cloud Console
- [ ] Created new project "ZeroThreat"
- [ ] Enabled Google Identity Services API
- [ ] Configured OAuth consent screen with your email
- [ ] Created OAuth 2.0 Web application credentials
- [ ] Added authorized JavaScript origins (localhost URIs)
- [ ] Copied the Client ID
- [ ] Updated both locations in login.html
- [ ] Tested the login flow

---

## 🆘 Troubleshooting

**Q: Can't find "Google Identity Services"?**
A: Search for `google.accounts.id` or just browse the API library

**Q: Getting "This app isn't verified"?**
A: During development, click "Continue anyway" - this is normal for unverified apps

**Q: Still seeing error popup?**
A: Make sure you:
1. ✅ Used the CORRECT Client ID (copy-paste carefully)
2. ✅ Updated BOTH locations in login.html
3. ✅ Added localhost origins to Google Cloud
4. ✅ Saved the file and refreshed browser

**Q: Can't see my project?**
A: Check the project dropdown at top-left of Google Cloud Console

---

## 📝 Once Setup is Complete

You'll have:
✅ Professional Google OAuth integration
✅ Real Google authentication (not mock)
✅ Production-ready setup
✅ Works with any Google account (once you add more test users)

---

## 🚀 Next: Add More Test Users (Optional)

Want to test with more Google accounts?

1. Go to **OAuth consent screen**
2. Scroll to **Test users**
3. Click **ADD USERS**
4. Add any email addresses you want to test with
5. They'll each get a sign-in option

---

**Ready to set it up? Follow the steps above and send me your Client ID, or let me know if you get stuck! 🎯**
