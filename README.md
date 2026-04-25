# WebVulnScan - Enterprise Vulnerability Scanner

> **Advanced Web Application Security Assessment Platform**
> 
> Automatically discover vulnerabilities in web applications with CVSS scoring, passive fingerprinting, and detailed remediation guidance.

## 🎯 Project Overview

WebVulnScan is a comprehensive web application vulnerability scanner combining:

- **Passive Detection**: Technology fingerprinting without triggering alerts
- **Active Scanning**: SQLi, XSS, SSRF, IDOR detection with intelligent payloads
- **Smart Crawling**: Recursive page discovery respecting scope and robots.txt
- **CVSS v3.1 Scoring**: Automated risk prioritization  
- **Report Generation**: Executive summaries with PoC and remediation steps
- **Enterprise Features**: RBAC, scan history, scheduling, concurrent scanning

## 📋 Quick Start

### Backend Setup

```bash
# Navigate to backend
cd backend

# Create virtual environment
python -m venv venv
source venv/bin/activate  # or: venv\Scripts\activate on Windows

# Install dependencies
pip install -r requirements.txt

# Configure environment
cp .env.example .env
# Edit .env with your database credentials

# Run server
uvicorn app.main:app --reload
```

Server runs at `http://localhost:8000`

**API Documentation**: http://localhost:8000/api/docs

### Frontend Setup

```bash
# Navigate to frontend
cd ..

# Open in browser
# Simply open index.html (static site - no build required)
python -m http.server 8001  # Optional: serve on port 8001
```

Frontend runs at `http://localhost:8001` or `file:///path/to/intern/index.html`

### Docker Setup (Recommended)

```bash
cd backend
docker-compose up -d
```

- **Database**: PostgreSQL at `localhost:5432`
- **Cache**: Redis at `localhost:6379`
- **API**: Backend at `http://localhost:8000`
- **Reverse Proxy**: Nginx at `http://localhost` (redirects to HTTPS)

## 🚀 Deployment

### Deploy to Render.com (Recommended)

Get your app online in minutes with **zero cost** on the free tier:

```bash
# 1. Push your code to GitHub
git push

# 2. Follow the quick start guide
# See: RENDER_QUICK_START.md

# 3. Your live URLs:
# Frontend: https://webvulnscan-web.onrender.com
# API: https://webvulnscan-api.onrender.com
# Docs: https://webvulnscan-api.onrender.com/api/docs
```

**Features:**
- ✅ Automatic deployments on push
- ✅ Managed PostgreSQL database
- ✅ Free tier ($0/month)
- ✅ HTTPS included
- ✅ Custom domain support

**Guides:**
- 📖 [Quick Start (5 min)](RENDER_QUICK_START.md)
- 📖 [Full Guide](RENDER_DEPLOYMENT_GUIDE.md)
- 📖 [Environment Variables](RENDER_ENV_VARIABLES.md)

### Other Deployment Options

- **AWS**: Elastic Beanstalk, ECS, EC2
- **Azure**: App Service, Container Instances
- **DigitalOcean**: App Platform, Droplets
- **Heroku**: Containers (paid only)
- **Self-hosted**: VPS with Docker (AWS, Linode, etc.)

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────┐
│ Frontend (Web UI)                                   │
│ ├─ React + TypeScript + Ant Design (Future)        │
│ ├─ Bootstrap 5 (Current)                           │
│ └─ REST API Client                                 │
└──────────────┬──────────────────────────────────────┘
               │ HTTPS
┌──────────────v──────────────────────────────────────┐
│ FastAPI Backend (API Server)                        │
│ ├─ Authentication & RBAC                           │
│ ├─ Scan Management                                 │
│ ├─ Event Processing                                │
│ ├─ Report Generation                               │
│ └─ Result Storage                                  │
└──────────────┬──────────────────────────────────────┘
               │
   ┌───────────┼───────────┐
   │           │           │
   v           v           v
┌─────┐   ┌───────┐   ┌──────┐
│  PG │   │ Redis │   │ Jobs │
│  DB │   │ Cache │   │ Queue│
└─────┘   └───────┘   └──────┘
               │
   ┌───────────┼───────────┐
   │           │           │
   v           v           v
┌─────────┐ ┌──────────┐ ┌──────┐
│Scrapy   │ │Vulnerable│ │Finger│
│Crawler  │ │Scanner   │ │ Prin │
└─────────┘ └──────────┘ └──────┘
```

## 🔐 API Endpoints

### Authentication
- `POST /api/v1/auth/register` - Register new user
- `POST /api/v1/auth/login` - Login and get tokens
- `POST /api/v1/auth/refresh` - Refresh access token
- `GET /api/v1/auth/me` - Get current user

### Scanning
- `POST /api/v1/scans` - Create new scan
- `GET /api/v1/scans` - List user's scans
- `GET /api/v1/scans/{id}` - Get scan details
- `POST /api/v1/scans/{id}/start` - Start scan
- `GET /api/v1/scans/{id}/report` - Get scan report (JSON/HTML)
- `DELETE /api/v1/scans/{id}` - Delete scan

## 🛠️ Technology Stack

### Frontend
- **Current**: Bootstrap 5.3, HTML, CSS, JavaScript
- **Planned**: React 18, TypeScript, Ant Design 5, Recharts

### Backend
- **Framework**: FastAPI (Python async)
- **Database**: PostgreSQL 15 (users, scans, findings)
- **Cache**: Redis 7 (sessions, caching)
- **Queue**: RQ (background scan jobs)

### Scanning
- **Crawling**: Scrapy (with Playwright for JS rendering)
- **Fingerprinting**: Custom regex + Wappalyzer patterns
- **SQLi Detection**: sqlmap API integration
- **XSS Testing**: XSStrike patterns
- **Header Analysis**: Custom checks

### Reporting
- **Templates**: Jinja2
- **PDF**: WeasyPrint
- **JSON**: Native Python dict serialization
- **HTML**: Custom templates with Bootstrap styling

### Deployment
- **Containerization**: Docker + Docker Compose
- **Reverse Proxy**: Nginx with TLS 1.3
- **CI/CD**: GitHub Actions
- **Monitoring**: Prometheus + Grafana (planned)

## 📊 Performance Targets

| Metric | Target |
|--------|--------|
| Pages Scanned | 500 pages in < 15 minutes |
| Detection Rate | ≥ 90% on standard benchmarks |
| False Positives | ≤ 5% |
| Concurrent Scans | Up to 10 targets |
| CVSS Accuracy | ≥ 95% |

## 🔍 Vulnerability Coverage

### Active Scanning
- ✅ SQL Injection (time-based, error-based, blind)
- ✅ Cross-Site Scripting (reflected, stored, DOM-based)  
- ✅ Server-Side Request Forgery
- ✅ Insecure Direct Object Reference
- ✅ Missing Security Headers
- ✅ Outdated Component Detection

### Passive Fingerprinting
- Web Servers: Apache, Nginx, IIS...
- CMS: WordPress, Joomla, Drupal...
- Frameworks: Django, Laravel, Flask, Spring...
- Libraries: jQuery, Bootstrap, React, Vue...
- Languages: PHP, Python, Node.js, Java...

## 📈 Development Timeline (12 Weeks)

**Month 1 - Foundation**
- Week 1: Architecture & dependency research
- Week 2: Git repo, Docker, CI/CD setup
- Week 3: User auth & RBAC
- Week 4: Web crawler with Scrapy + Playwright

**Month 2 - Scanning**
- Week 5: Passive fingerprinting
- Week 6: SQLi & XSS active scanning
- Week 7: SSRF & IDOR detection
- Week 8: CVSS calculator & JSON reporting

**Month 3 - Polish**
- Week 9: React dashboard + visualizations
- Week 10: PDF report generation
- Week 11: Internal testing on DVWA/WebGoat
- Week 12: Code audit, deployment, demo

## 🚀 Deployment

### Docker Compose
```bash
cd backend
docker-compose up -d
```

Brings up: PostgreSQL, Redis, FastAPI, Nginx

### Manual Deployment

**1. Install PostgreSQL**
```bash
sudo apt-get install postgresql postgresql-contrib
createuser westvulnscan
createdb -O westvulnscan westvulnscan
```

**2. Configure & Run Backend**
```bash
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
# Edit .env with database URL
uvicorn app.main:app --host 0.0.0.0 --port 8000
```

**3. Setup Nginx**
```bash
sudo cp nginx.conf /etc/nginx/nginx.conf
sudo systemctl restart nginx
```

**4. Enable HTTPS**
Use Let's Encrypt:
```bash
sudo certbot certonly --nginx -d your-domain.com
```

## 📝 Configuration

Key environment variables in `backend/.env`:

```
DATABASE_URL=postgresql://user:pass@localhost:5432/westvulnscan
REDIS_URL=redis://localhost:6379/0
SECRET_KEY=your-secret-key-here
MAX_CONCURRENT_SCANS=10
MAX_PAGES_PER_SCAN=500
SCAN_TIMEOUT_MINUTES=15
```

See `backend/.env.example` for all options.

## ✅ Testing

```bash
# Unit & integration tests
cd backend
pytest tests/

# With coverage
pytest tests/ --cov=app --cov-report=html

# Security scanning
bandit -r app/
```

Target: **85%+ code coverage**

## 📚 Documentation

- **API Docs** (Swagger): http://localhost:8000/api/docs
- **ReDoc**: http://localhost:8000/api/redoc
- **Architecture**: See `backend/README.md`

## 🤝 Contributing

1. Create feature branch: `git checkout -b feature/name`
2. Commit changes: `git commit -am 'Add feature'`
3. Push: `git push origin feature/name`
4. Create Pull Request against `develop` branch

## 🔒 Security

- Argon2 password hashing
- JWT token authentication with HttpOnly cookies
- HTTPS enforcement (TLS 1.3)
- CORS restrictions
- Rate limiting
- Input validation & sanitization
- Security headers (CSP, X-Frame-Options, etc.)
- Regular dependency updates

## 📄 License

Proprietary - Intern Training Project

## 👥 Team

- **Project**: WebVulnScan
- **Phase**: Month 1-3 Implementation
- **Lead**: Security Training Program

---

<div align="center">

**Questions?** → Check [Swagger API Docs](http://localhost:8000/api/docs)

**Issues?** → Create GitHub issue with details

</div>
