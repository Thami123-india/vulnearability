# WebVulnScan Frontend Integration

This document describes the React + Ant Design frontend migration plan for WebVulnScan.

## Overview

The frontend will be migrated from Bootstrap to a modern React + TypeScript stack with Ant Design components and Recharts visualizations.

## Project Structure

```
frontend/
├── src/
│   ├── components/
│   │   ├── Auth/
│   │   │   ├── LoginForm.tsx
│   │   │   ├── RegisterForm.tsx
│   │   │   └── ProtectedRoute.tsx
│   │   ├── Scanner/
│   │   │   ├── ScanForm.tsx
│   │   │   └── ScanProgress.tsx
│   │   ├── Dashboard/
│   │   │   ├── StatCard.tsx
│   │   │   ├── VulnerabilityChart.tsx
│   │   │   └── RecentScans.tsx
│   │   └── Layout/
│   │       ├── Header.tsx
│   │       ├── Sidebar.tsx
│   │       └── Footer.tsx
│   ├── pages/
│   │   ├── Home.tsx
│   │   ├── Dashboard.tsx
│   │   ├── Scanner.tsx
│   │   ├── Reports.tsx
│   │   ├── History.tsx
│   │   ├── Settings.tsx
│   │   └── NotFound.tsx
│   ├── services/
│   │   ├── api.ts
│   │   ├── authService.ts
│   │   └── scanService.ts
│   ├── hooks/
│   │   ├── useAuth.ts
│   │   └── useScans.ts
│   ├── styles/
│   │   ├── theme.ts
│   │   └── global.css
│   ├── App.tsx
│   └── index.tsx
├── public/
│   └── index.html
├── package.json
├── tsconfig.json
└── Dockerfile
```

## Dependencies

```json
{
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-router-dom": "^6.20.0",
    "typescript": "^5.3.0",
    "antd": "^5.11.0",
    "recharts": "^2.10.0",
    "axios": "^1.6.0",
    "@tanstack/react-query": "^5.25.0",
    "zustand": "^4.4.0"
  }
}
```

## Key Features

### 1. Authentication
- Login/Register with JWT tokens
- Token refresh mechanism
- Protected routes
- Remember me functionality

### 2. Dashboard
- Real-time scan statistics
- Vulnerability trend charts
- Recent scan history
- Quick action buttons

### 3. Scanner
- Target URL input with validation
- Scope configuration
- Mode selection (Passive/Aggressive)
- Real-time progress tracking

### 4. Reports
- Detailed vulnerability findings
- Severity distribution charts
- Technology fingerprinting table
- Export to JSON/HTML/PDF

### 5. Settings
- User profile management
- Notification preferences
- Theme selection (dark/light)
- API key management

## Styling Approach

### Ant Design Customization
```typescript
// theme.ts
const token = {
  colorPrimary: '#00d4ff',
  colorSuccess: '#10b981',
  colorWarning: '#f39c12',
  colorError: '#e74c3c',
  colorTextBase: '#f1f5f9',
  colorBgBase: '#0a0e1a',
  borderRadius: 8,
};
```

### Dark Theme
- Primary: #00d4ff (Cyan)
- Secondary: #7c3aed (Purple)
- Background: #0a0e1a (Dark)
- Text: #f1f5f9 (Light)

## API Integration

All API calls go through a centralized service:

```typescript
// services/api.ts
const api = axios.create({
  baseURL: process.env.REACT_APP_API_URL || 'http://localhost:8000/api/v1',
  withCredentials: true,
});

// Auto-inject auth token
api.interceptors.request.use(config => {
  const token = localStorage.getItem('access_token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Handle token refresh on 401
api.interceptors.response.use(
  response => response,
  async error => {
    if (error.response?.status === 401) {
      // Refresh token and retry
    }
    return Promise.reject(error);
  }
);
```

## State Management

Using Zustand for global state:

```typescript
// stores/authStore.ts
const useAuth = create((set) => ({
  user: null,
  token: null,
  login: async (email, password) => { /* ... */ },
  logout: () => { /* ... */ },
  refreshToken: async () => { /* ... */ },
}));
```

## Data Fetching

Using TanStack Query with custom hooks:

```typescript
// hooks/useScans.ts
export const useScans = () => {
  return useQuery({
    queryKey: ['scans'],
    queryFn: () => api.get('/scans'),
  });
};

export const useCreateScan = () => {
  return useMutation({
    mutationFn: (data) => api.post('/scans', data),
  });
};
```

## Build & Deployment

### Development
```bash
npm install
npm start
```

Runs on `http://localhost:3000`

### Production Build
```bash
npm run build
docker build -t westvulnscan-frontend .
docker run -p 3000:3000 westvulnscan-frontend
```

## Accessibility

- WCAG 2.1 Level AA compliance
- Keyboard navigation support
- Screen reader compatible
- Color contrast ratios ≥ 4.5:1

## Performance

- Code splitting with React.lazy()
- Component memoization with React.memo
- Image optimization
- Bundle size < 100KB (gzipped)

## Testing

```bash
npm test  # unit tests with Jest
npm run e2e  # E2E tests with Playwright
```

Target: 85%+ code coverage

## Migration Timeline

1. **Week 1-2**: Setup React project, install dependencies
2. **Week 3-4**: Build Auth & Layout components
3. **Week 5-6**: Implement Scanner & Dashboard
4. **Week 7-8**: Add Reports & History pages
5. **Week 9-10**: Integrate API calls, error handling
6. **Week 11**: Styling & theme customization
7. **Week 12**: Testing, optimization, deployment

## Next Steps

1. Initialize React project with Create React App or Vite
2. Install required dependencies
3. Set up TypeScript configuration
4. Create Ant Design theme customization
5. Begin component development
