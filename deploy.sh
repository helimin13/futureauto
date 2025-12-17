#!/bin/bash

# AutoVision Next - Quick Deployment Script
# This script helps you deploy to various platforms

set -e

echo "🚀 AutoVision Next - Deployment Helper"
echo "=================================="

# Check if we're in the right directory
if [ ! -f "package.json" ]; then
    echo "❌ Error: package.json not found. Please run this script from the project root."
    exit 1
fi

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "📦 Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit: AutoVision Next application"
    echo "✅ Git repository initialized"
fi

echo ""
echo "Choose your deployment platform:"
echo "1) Vercel (Recommended)"
echo "2) Netlify"
echo "3) Railway"
echo "4) Docker (Local)"
echo "5) Build for custom deployment"
echo ""

read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo "🔧 Deploying to Vercel..."
        echo "📋 Prerequisites:"
        echo "   - Vercel account (https://vercel.com)"
        echo "   - GitHub repository"
        echo ""
        echo "📝 Steps:"
        echo "   1. Push code to GitHub"
        echo "   2. Import repository in Vercel"
        echo "   3. Configure environment variables"
        echo ""
        echo "🌐 Opening Vercel..."
        if command -v xdg-open > /dev/null; then
            xdg-open "https://vercel.com/new"
        elif command -v open > /dev/null; then
            open "https://vercel.com/new"
        else
            echo "Manually visit: https://vercel.com/new"
        fi
        
        echo ""
        echo "⚙️  Required Environment Variables for Vercel:"
        echo "   NEXTAUTH_URL=https://your-app.vercel.app"
        echo "   NEXTAUTH_SECRET=$(openssl rand -base64 32 2>/dev/null || echo 'generate-32-byte-secret')"
        echo "   GOOGLE_CLIENT_ID=your-google-client-id"
        echo "   GOOGLE_CLIENT_SECRET=your-google-client-secret"
        ;;
        
    2)
        echo "🔧 Deploying to Netlify..."
        echo "📋 Prerequisites:"
        echo "   - Netlify account (https://netlify.com)"
        echo ""
        echo "📝 Steps:"
        echo "   1. Build the application"
        echo "   2. Deploy to Netlify"
        echo ""
        
        echo "🏗️  Building application..."
        npm run build
        
        echo "🌐 Opening Netlify..."
        if command -v xdg-open > /dev/null; then
            xdg-open "https://app.netlify.com/drop"
        elif command -v open > /dev/null; then
            open "https://app.netlify.com/drop"
        else
            echo "Manually visit: https://app.netlify.com/drop"
        fi
        
        echo ""
        echo "📁 Deploy the .next folder to Netlify"
        ;;
        
    3)
        echo "🔧 Deploying to Railway..."
        echo "📋 Prerequisites:"
        echo "   - Railway account (https://railway.app)"
        echo "   - Railway CLI installed"
        echo ""
        
        if ! command -v railway > /dev/null; then
            echo "📦 Installing Railway CLI..."
            npm install -g @railway/cli
        fi
        
        echo "🏗️  Building and deploying..."
        npm run build
        railway login
        railway up
        
        echo "✅ Deployed to Railway!"
        ;;
        
    4)
        echo "🐳 Building Docker image..."
        
        if [ ! -f "Dockerfile" ]; then
            echo "📝 Creating Dockerfile..."
            cat > Dockerfile << 'EOF'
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
RUN mkdir .next
RUN chown nextjs:nodejs .next

COPY --from=builder --chown=nextjs:nodejs /app/.next/standalone ./
COPY --from=builder --chown=nextjs:nodejs /app/.next/static ./.next/static

USER nextjs

EXPOSE 3000
ENV PORT 3000
CMD ["node", "server.js"]
EOF
        fi
        
        echo "🏗️  Building Docker image..."
        docker build -t autovision-next .
        
        echo "🚀 Running Docker container..."
        docker run -p 3000:3000 --name autovision-app autovision-next
        
        echo "✅ Application running on http://localhost:3000"
        echo "🛑 Stop with: docker stop autovision-app"
        ;;
        
    5)
        echo "🏗️  Building for custom deployment..."
        
        echo "📦 Installing dependencies..."
        npm ci
        
        echo "🔍 Running linting..."
        npm run lint
        
        echo "🏗️  Building application..."
        npm run build
        
        echo "✅ Build complete!"
        echo ""
        echo "📁 Build output: .next folder"
        echo "🚀 Start with: npm start"
        echo ""
        echo "⚙️  Don't forget to set environment variables:"
        echo "   NEXTAUTH_URL=https://your-domain.com"
        echo "   NEXTAUTH_SECRET=your-super-secret-key"
        echo "   DATABASE_URL=your-database-connection-string"
        ;;
        
    *)
        echo "❌ Invalid choice. Please select 1-5."
        exit 1
        ;;
esac

echo ""
echo "🎉 Deployment process initiated!"
echo ""
echo "📚 Additional Resources:"
echo "   - Full deployment guide: DEPLOYMENT.md"
echo "   - Environment variables: .env.example"
echo "   - API documentation: /api/docs"
echo ""
echo "🐛 If you encounter issues:"
echo "   1. Check environment variables"
echo "   2. Verify build logs"
echo "   3. Ensure all dependencies are installed"
echo "   4. Check deployment platform documentation"
echo ""
echo "✨ Happy deploying!"