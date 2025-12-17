# AutoVision Next - Deployment Guide

This guide covers multiple deployment options for your AutoVision Next application.

## 🚀 Quick Deployment Options

### 1. Vercel (Recommended for Next.js)

**Prerequisites:**
- Vercel account (free)
- GitHub/GitLab/Bitbucket account

**Steps:**
```bash
# 1. Push to GitHub
git add .
git commit -m "Ready for deployment"
git push origin main

# 2. Deploy to Vercel
# Visit https://vercel.com
# Click "New Project"
# Import your GitHub repository
# Vercel will auto-detect Next.js and deploy
```

**Environment Variables in Vercel:**
- `NEXTAUTH_URL`: `https://your-app.vercel.app`
- `NEXTAUTH_SECRET`: Generate with `openssl rand -base64 32`
- `GOOGLE_CLIENT_ID`: Your Google OAuth client ID
- `GOOGLE_CLIENT_SECRET`: Your Google OAuth client secret

### 2. Netlify

**Steps:**
```bash
# 1. Build the application
npm run build

# 2. Deploy to Netlify
# Visit https://netlify.com
# Drag and drop the `.next` folder or connect Git
```

**Build Settings:**
- Build command: `npm run build`
- Publish directory: `.next`
- Node version: `18.x`

### 3. Railway

```bash
# 1. Install Railway CLI
npm install -g @railway/cli

# 2. Login and deploy
railway login
railway init
railway up
```

### 4. DigitalOcean App Platform

```bash
# 1. Install doctl
curl -sSL https://sh.do.co/install | sh

# 2. Deploy
doctl apps create --spec web
doctl apps deploy
```

## 🐳 Docker Deployment

### Dockerfile
```dockerfile
FROM node:18-alpine AS base

# Install dependencies only when needed
FROM base AS deps
RUN apk add --no-cache libc6-compat
WORKDIR /app

COPY package.json package-lock.json* ./
RUN npm ci

# Rebuild the source code only when needed
FROM base AS builder
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
COPY . .

ENV NEXT_TELEMETRY_DISABLED 1

RUN npm run build

# Production image, copy all the files and run next
FROM base AS runner
WORKDIR /app

ENV NODE_ENV production
ENV NEXT_TELEMETRY_DISABLED 1

RUN addgroup --system --gid 1001 nodejs
RUN adduser --system --uid 1001 nextjs

COPY --from=builder /app/public ./public

# Set the correct permission for prerender cache
RUN mkdir .next
RUN chown nextjs:nodejs .next

# Automatically leverage output traces to reduce image size
COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

USER nextjs

EXPOSE 3000

ENV PORT 3000
ENV HOSTNAME "0.0.0.0"

CMD ["node", "server.js"]
```

### Docker Compose
```yaml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "3000:3000"
    environment:
      - NODE_ENV=production
      - NEXTAUTH_URL=http://localhost:3000
      - NEXTAUTH_SECRET=your-secret-here
    restart: unless-stopped

  # Optional: Add database
  postgres:
    image: postgres:15
    environment:
      POSTGRES_DB: autovision
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: password
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

volumes:
  postgres_data:
```

**Deploy with Docker:**
```bash
# Build and run
docker build -t autovision-next .
docker run -p 3000:3000 autovision-next

# Or with Docker Compose
docker-compose up -d
```

## ☁️ Cloud Platform Deployment

### AWS Amplify

```bash
# 1. Install Amplify CLI
npm install -g @aws-amplify/cli

# 2. Initialize and deploy
amplify init
amplify add hosting
amplify publish
```

### Google Cloud Platform

```bash
# 1. Install gcloud CLI
curl https://sdk.cloud.google.com | bash

# 2. Deploy to Cloud Run
gcloud builds submit --tag gcr.io/PROJECT-ID/autovision
gcloud run deploy --image gcr.io/PROJECT-ID/autovision --platform managed
```

### Azure Static Web Apps

```bash
# 1. Install Azure CLI
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# 2. Deploy
az webapp up --resource-group myResourceGroup --name autovision-next
```

## 🔧 Production Configuration

### Environment Variables
Create `.env.production`:
```env
# Authentication
NEXTAUTH_URL=https://your-domain.com
NEXTAUTH_SECRET=your-super-secret-key-here

# Database (if using)
DATABASE_URL=postgresql://user:password@host:port/database

# Google OAuth (optional)
GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret

# API Keys (if using external services)
ZAI_API_KEY=your-z-ai-sdk-key

# Analytics (optional)
VERCEL_ANALYTICS_ID=your-vercel-id
```

### Next.js Configuration
Update `next.config.js` for production:
```javascript
/** @type {import('next').NextConfig} */
const nextConfig = {
  output: 'standalone',
  experimental: {
    serverComponentsExternalPackages: ['@prisma/client'],
  },
  images: {
    domains: ['your-domain.com', 'cdn.your-domain.com'],
  },
  env: {
    NEXTAUTH_URL: process.env.NEXTAUTH_URL,
  },
}

module.exports = nextConfig
```

### Package.json Scripts
```json
{
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint",
    "deploy:vercel": "vercel --prod",
    "deploy:netlify": "npm run build && netlify deploy --prod --dir=.next",
    "docker:build": "docker build -t autovision-next .",
    "docker:run": "docker run -p 3000:3000 autovision-next"
  }
}
```

## 🔒 Security Considerations

### 1. Environment Variables
- Never commit `.env` files to version control
- Use different secrets for development and production
- Rotate secrets regularly

### 2. Next.js Security
```javascript
// next.config.js
const nextConfig = {
  async headers() {
    return [
      {
        source: '/(.*)',
        headers: [
          {
            key: 'X-Frame-Options',
            value: 'DENY',
          },
          {
            key: 'X-Content-Type-Options',
            value: 'nosniff',
          },
          {
            key: 'Referrer-Policy',
            value: 'origin-when-cross-origin',
          },
        ],
      },
    ]
  },
}
```

### 3. Authentication Security
- Use strong NEXTAUTH_SECRET
- Enable HTTPS in production
- Configure proper CORS policies

## 📊 Performance Optimization

### 1. Build Optimization
```bash
# Analyze bundle size
npm install @next/bundle-analyzer
npx next build --analyze
```

### 2. Caching Strategy
```javascript
// next.config.js
const nextConfig = {
  async rewrites() {
    return [
      {
        source: '/api/:path*',
        headers: [
          {
            key: 'Cache-Control',
            value: 's-maxage=86400',
          },
        ],
      },
    ]
  },
}
```

### 3. Image Optimization
```javascript
// next.config.js
const nextConfig = {
  images: {
    formats: ['image/webp', 'image/avif'],
    minimumCacheTTL: 60 * 60 * 24 * 30, // 30 days
  },
}
```

## 🚦 CI/CD Pipeline

### GitHub Actions
Create `.github/workflows/deploy.yml`:
```yaml
name: Deploy to Production

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: '18'
        cache: 'npm'
    
    - name: Install dependencies
      run: npm ci
    
    - name: Run tests
      run: npm run lint
    
    - name: Build application
      run: npm run build
      env:
        NEXTAUTH_SECRET: ${{ secrets.NEXTAUTH_SECRET }}
    
    - name: Deploy to Vercel
      uses: amondnet/vercel-action@v20
      with:
        vercel-token: ${{ secrets.VERCEL_TOKEN }}
        vercel-org-id: ${{ secrets.ORG_ID }}
        vercel-project-id: ${{ secrets.PROJECT_ID }}
```

## 🔍 Monitoring and Analytics

### 1. Vercel Analytics
- Built-in with Vercel deployment
- Real-time performance metrics
- Core Web Vitals tracking

### 2. Sentry Integration
```bash
npm install @sentry/nextjs
```

```javascript
// sentry.client.config.js
import * as Sentry from '@sentry/nextjs'

Sentry.init({
  dsn: 'YOUR_SENTRY_DSN',
})
```

### 3. Custom Analytics
```javascript
// lib/analytics.js
export function trackEvent(eventName, properties) {
  if (typeof window !== 'undefined' && window.gtag) {
    window.gtag('event', eventName, properties)
  }
}
```

## 🌐 Domain Configuration

### Custom Domain Setup
1. **Vercel**: Go to Project Settings → Domains
2. **Netlify**: Site settings → Domain management
3. **Custom**: Update DNS records to point to your platform

### SSL Certificate
- Most platforms provide free SSL certificates
- Ensure HTTPS is enforced
- Update any hardcoded HTTP URLs

## 🚀 Pre-Deployment Checklist

- [ ] Environment variables configured
- [ ] Build runs successfully
- [ ] All tests pass
- [ ] Linting passes
- [ ] Images optimized
- [ ] Database connections tested
- [ ] Authentication flows work
- [ ] Performance budget met
- [ ] Security headers configured
- [ ] Custom domain pointed
- [ ] Monitoring set up
- [ ] Backup strategy planned

## 🆘 Troubleshooting

### Common Issues

1. **Build Fails**
   ```bash
   # Clear cache
   rm -rf .next
   npm run build
   ```

2. **Environment Variables Missing**
   ```bash
   # Verify variables are set
   vercel env ls
   ```

3. **Authentication Issues**
   ```bash
   # Check NEXTAUTH_URL matches deployment URL
   echo $NEXTAUTH_URL
   ```

4. **Performance Issues**
   ```bash
   # Analyze bundle
   npm run build --analyze
   ```

### Deployment Logs
- **Vercel**: Dashboard → Functions → Logs
- **Netlify**: Site settings → Functions → Functions
- **Railway**: `railway logs`
- **Docker**: `docker logs <container-id>`

---

## 🎯 Recommended Deployment Path

**For Beginners**: Vercel (easiest, free tier)
**For Professionals**: AWS Amplify or Google Cloud
**For Enterprise**: DigitalOcean or Azure
**For Control**: Docker on your own server

Choose based on your requirements, budget, and technical expertise!