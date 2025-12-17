# 🚗 AutoVision Next

**Next-Generation Automotive Engineering Platform**

A comprehensive full-stack web application that showcases cutting-edge automotive technologies through interactive simulations, real-time analytics, and immersive visualizations for electric vehicles, autonomous driving, and advanced driver assistance systems.

![AutoVision Next](https://img.shields.io/badge/AutoVision-Next-blue?style=for-the-badge&logo=next.js)
![Next.js](https://img.shields.io/badge/Next.js-15-black?style=for-the-badge&logo=next.js)
![TypeScript](https://img.shields.io/badge/TypeScript-5-blue?style=for-the-badge&logo=typescript)
![Tailwind CSS](https://img.shields.io/badge/Tailwind-4-38B2AC?style=for-the-badge&logo=tailwind-css)

## ✨ Features

### 🎯 Core Platform
- **🏠 Landing Page** - Stunning hero section with interactive navigation
- **📊 Analytics Dashboard** - Real-time vehicle performance metrics
- **🖼️ Engineering Gallery** - Interactive 3D models and simulations
- **🎥 Video Library** - Educational content and tutorials
- **🔐 Authentication System** - Secure user management with NextAuth.js

### 🚗 Technology Modules
- **🔋 Electric Vehicles** - Battery analytics, motor systems, charging infrastructure
- **🤖 Autonomous Driving** - AI perception, sensor fusion, path planning
- **🛡️ ADAS Systems** - Lane assist, adaptive cruise, collision detection
- **⚡ Future Powertrains** - Hydrogen fuel cells, solid-state batteries

### 🛠 Technical Stack
- **Frontend**: Next.js 15, TypeScript 5, Tailwind CSS 4
- **UI Components**: shadcn/ui with Lucide icons
- **Authentication**: NextAuth.js with OAuth providers
- **Backend**: Next.js API routes with z-ai-web-dev-sdk
- **State Management**: React hooks and context
- **Styling**: Responsive design with dark/light mode

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ or Bun
- Git repository for deployment

### Installation
```bash
# Clone the repository
git clone <your-repo-url>
cd autovision-next

# Install dependencies
bun install

# Copy environment variables
cp .env.example .env.local

# Start development server
bun run dev
```

### Environment Setup
Edit `.env.local` with your configuration:
```env
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=your-super-secret-key
GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret
```

Open [http://localhost:3000](http://localhost:3000) to view the application.

## 🌐 Deployment

### 🚀 One-Click Deployment (Recommended)

#### Vercel (Easiest)
[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/yourusername/autovision-next)

#### Netlify
[![Deploy to Netlify](https://www.netlify.com/img/deploy/button.svg)](https://app.netlify.com/start/deploy?repository=https://github.com/yourusername/autovision-next)

### 📋 Manual Deployment

#### Option 1: Quick Deploy Script
```bash
# Make script executable (Linux/Mac)
chmod +x deploy.sh

# Run deployment helper
./deploy.sh
```

#### Option 2: Platform-Specific

**Vercel:**
```bash
# Install Vercel CLI
npm i -g vercel

# Deploy
vercel --prod
```

**Netlify:**
```bash
# Build and deploy
npm run build
netlify deploy --prod --dir=.next
```

**Docker:**
```bash
# Build image
docker build -t autovision-next .

# Run container
docker run -p 3000:3000 autovision-next
```

### ⚙️ Environment Variables for Production

| Variable | Description | Example |
|-----------|-------------|----------|
| `NEXTAUTH_URL` | Your deployed app URL | `https://your-app.vercel.app` |
| `NEXTAUTH_SECRET` | Authentication secret | Generate with `openssl rand -base64 32` |
| `GOOGLE_CLIENT_ID` | Google OAuth client ID | From Google Console |
| `GOOGLE_CLIENT_SECRET` | Google OAuth secret | From Google Console |
| `DATABASE_URL` | Database connection | PostgreSQL connection string |

📖 **Complete deployment guide**: See [DEPLOYMENT.md](./DEPLOYMENT.md)

## 🎮 Demo Accounts

Access the platform with these demo credentials:

| Role | Email | Password | Access |
|-------|--------|----------|---------|
| Engineer | `engineer@autovision.com` | `demo123` | Full access to all modules |
| Student | `student@autovision.com` | `demo123` | Learning modules and basic analytics |

## 📱 Application Structure

```
src/
├── app/                    # Next.js App Router
│   ├── api/               # Backend API routes
│   │   ├── auth/          # NextAuth.js endpoints
│   │   ├── engineering/    # Engineering data API
│   │   └── simulations/   # AI-powered simulations
│   └── page.tsx           # Main application page
├── components/            # React components
│   ├── ui/              # shadcn/ui components
│   ├── AnalyticsDashboard.tsx
│   ├── AutomotiveGallery.tsx
│   ├── AuthPage.tsx
│   └── VideoLibrary.tsx
└── lib/                  # Utilities and configurations
```

## 🔧 Development

### Available Scripts
```bash
# Development
bun run dev          # Start development server
bun run build        # Build for production
bun run start        # Start production server
bun run lint         # Run ESLint
bun run type-check   # TypeScript type checking

# Deployment
./deploy.sh           # Interactive deployment helper
```

### Key Features

#### 📊 Analytics Dashboard
- Real-time vehicle performance metrics
- Battery efficiency and thermal monitoring
- Energy consumption analysis
- System health diagnostics
- Interactive charts and progress indicators

#### 🖼️ Engineering Gallery
- High-resolution component images
- Interactive 3D models
- Category filtering and search
- Grid and list view modes
- Engagement metrics

#### 🎥 Video Library
- Educational content and tutorials
- Video player with controls
- Category organization
- Search and filtering
- Featured content section

#### 🔐 Authentication
- NextAuth.js integration
- Multiple OAuth providers
- Demo account system
- Role-based access control
- Secure session management

## 🤖 AI Integration

The platform leverages **z-ai-web-dev-sdk** for:
- **Simulation Engine** - AI-powered vehicle performance simulations
- **Data Analysis** - Intelligent processing of engineering data
- **Content Generation** - Automated educational content creation

Example simulation API:
```javascript
// Battery thermal simulation
const response = await zai.chat.completions.create({
  messages: [
    { role: 'system', content: 'You are an automotive engineering expert' },
    { role: 'user', content: 'Simulate battery thermal management...' }
  ]
});
```

## 🎨 Design System

### UI Components
- **shadcn/ui** - Complete component library
- **Lucide Icons** - Consistent iconography
- **Tailwind CSS** - Utility-first styling
- **Dark Mode** - Built-in theme switching

### Responsive Design
- **Mobile-First** - Optimized for all devices
- **Touch-Friendly** - 44px minimum touch targets
- **Accessibility** - ARIA labels and semantic HTML
- **Performance** - Optimized images and lazy loading

## 🔒 Security

- **Authentication** - Secure session management
- **Environment Variables** - No hardcoded secrets
- **HTTPS Only** - Production SSL enforcement
- **CORS Protection** - Proper cross-origin policies
- **Input Validation** - Type-safe form handling

## 📈 Performance

- **Bundle Optimization** - Code splitting and tree shaking
- **Image Optimization** - Next.js Image component
- **Caching Strategy** - API response caching
- **Core Web Vitals** - Performance monitoring
- **Loading States** - Skeleton screens and spinners

## 🧪 Testing

```bash
# Linting
bun run lint

# Type checking
bun run type-check

# Build verification
bun run build
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Next.js** - React framework for production
- **shadcn/ui** - Beautiful component library
- **Tailwind CSS** - Utility-first CSS framework
- **Lucide** - Icon library
- **Z.ai** - AI SDK for simulations

## 📞 Support

- **Documentation**: [DEPLOYMENT.md](./DEPLOYMENT.md)
- **Issues**: [GitHub Issues](https://github.com/yourusername/autovision-next/issues)
- **Discussions**: [GitHub Discussions](https://github.com/yourusername/autovision-next/discussions)

---

**Built with ❤️ for the automotive engineering community**

🚀 **Ready to deploy?** Start with `./deploy.sh` or check the [deployment guide](./DEPLOYMENT.md)!
