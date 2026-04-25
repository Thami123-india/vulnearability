# Environment Variables Configuration for Render Deployment

## Required Variables for Backend (webvulnscan-api)

### Database Connection
```
DATABASE_URL=postgresql://postgres:PASSWORD@YOUR_HOST:5432/webvulnscan
```
- **Where to get it**: Render PostgreSQL Dashboard → Internal Database URL
- **Format**: `postgresql://user:password@host:port/dbname`
- **Example**: `postgresql://postgres:abc123xyz@dpg-abc123.postgres.render.com:5432/webvulnscan`

### JWT Secret
```
JWT_SECRET=your-secret-key-here-at-least-32-characters-long
```
- **How to generate**: 
  ```bash
  python -c "import secrets; print(secrets.token_urlsafe(32))"
  ```
  Or use an online generator: https://randomkeygen.com/
- **Minimum length**: 32 characters
- **Keep it secret**: Do not share this value

### Environment
```
ENVIRONMENT=production
```
- **Options**: `production`, `development`, `testing`
- **Use**: `production` for Render deployment

### CORS Origins
```
CORS_ORIGINS=https://webvulnscan-web.onrender.com
```
- **Format**: `https://your-frontend-url`
- **Multiple URLs**: (separate with commas)
  ```
  https://webvulnscan-web.onrender.com,https://localhost:3000,https://yourdomain.com
  ```
- **Purpose**: Prevents unauthorized cross-origin requests

## Optional Variables

### Logging
```
LOG_LEVEL=info
```
- **Options**: `debug`, `info`, `warning`, `error`, `critical`
- **Default**: `info`
- **Recommendation for production**: `info` or `warning`

### Redis Cache (Optional)
```
REDIS_URL=redis://localhost:6379/0
```
- **Only if using caching**: Currently handled by Docker internally
- **For Render**: Not needed on free tier

### API Rate Limiting
```
RATE_LIMIT=100
RATE_LIMIT_PERIOD=3600
```
- **Default**: 100 requests per hour
- **Adjust**: Based on your needs

## How to Set Variables in Render

### Step 1: Go to Your Backend Service
1. Render Dashboard → `webvulnscan-api` service
2. Click **Settings** tab

### Step 2: Find Environment Variables Section
1. Scroll to **Environment**
2. Click **Add Environment Variable** for each variable

### Step 3: Add Each Variable
```
Key: DATABASE_URL
Value: postgresql://postgres:PASSWORD@host:5432/webvulnscan
```

```
Key: JWT_SECRET
Value: [your-32-char-secret-here]
```

```
Key: ENVIRONMENT
Value: production
```

```
Key: CORS_ORIGINS
Value: https://webvulnscan-web.onrender.com
```

### Step 4: Deploy
1. Click **Save Changes**
2. Go to **Deploys** tab
3. Click **Deploy** button to redeploy with new variables

## Generating a Secure JWT_SECRET

### Option 1: Python
```bash
python3 << 'EOF'
import secrets
secret = secrets.token_urlsafe(32)
print(f"JWT_SECRET={secret}")
EOF
```

### Option 2: OpenSSL
```bash
openssl rand -base64 32
```

### Option 3: Online Tool
Visit: https://randomkeygen.com/
Copy any one of the generated codes

## Keeping Secrets Secure

✅ **DO:**
- Use strong, random values (32+ characters)
- Store in Render's environment variables UI (encrypted)
- Rotate JWT_SECRET occasionally
- Use different secrets for different environments

❌ **DON'T:**
- Commit secrets to GitHub
- Share JWT_SECRET in messages/emails
- Use simple/predictable values
- Reuse the same secret across services

## Checking Your Configuration

After setting variables, test the deployment:

```bash
# Get your API URL
curl https://webvulnscan-api.onrender.com/api/health
# Should return: {"status": "healthy"}

# Try authentication
curl -X POST https://webvulnscan-api.onrender.com/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"test","email":"test@example.com","password":"Test123!"}'
```

## Troubleshooting

### "500 Internal Server Error"
**Check logs:**
1. Render Dashboard → `webvulnscan-api`
2. Click **Logs** tab
3. Look for error messages, usually related to:
   - Missing `DATABASE_URL`
   - Invalid `JWT_SECRET` format
   - Database connection issues

### "Service won't start"
**Check:**
- All required variables are set
- `DATABASE_URL` is complete and correct
- No typos in variable names/values

### "Variables not taking effect"
**Solution:**
1. Set the variable in Render UI
2. Go to **Deploys** tab
3. Manually trigger a new deployment by clicking **Deploy**
4. Wait for the new deployment to complete

## Production Checklist

- [ ] `DATABASE_URL` is set correctly
- [ ] `JWT_SECRET` is strong (32+ chars, random)
- [ ] `ENVIRONMENT` is set to `production`
- [ ] `CORS_ORIGINS` matches your frontend URL
- [ ] `LOG_LEVEL` is appropriate (not `debug`)
- [ ] Backend service is in "Live" state
- [ ] PostgreSQL service is in "Live" state
- [ ] Test signup/login works on frontend

---

**Need to update variables?** Just change them in Render UI → Deploy again. The new values take effect automatically.
