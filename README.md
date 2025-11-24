# Personal Dynamic Website

A premium personal website with interactive animations, dynamic content, and multi-purpose pages. Built with modern web technologies for optimal performance and developer experience.

## 🎯 Project Overview

**Status:** Foundation Complete (Story 1.1)  
**Timeline:** 1-week MVP  
**Team:** Solo developer (James)  

This is a fullstack application combining:
- **Frontend:** Next.js 14 with GSAP animations and Three.js 3D graphics
- **Backend:** Express.js API with PostgreSQL and Redis
- **Monorepo:** Turborepo for efficient builds and code sharing
- **Deployment:** Vercel (frontend) + AWS (backend)

## ✨ Features

### Core MVP (Stories 1.1-1.5)
- ✅ Monorepo setup with Turborepo
- ⏳ Dynamic homepage with backend CMS
- ⏳ Gamified interactions (liquid ripples, cursor tracking)
- ⏳ Portfolio showcase with filtering
- ⏳ Multi-purpose pages (fundraiser, NFT sales)

### Post-MVP (Stories 2.1-6.1)
- Interactive animations (GSAP)
- Live content aggregation (TMDB, Spotify)
- Admin dashboard
- Stripe payment integration
- Advanced analytics

## 🚀 Quick Start

### Prerequisites
- Node.js 20+
- npm 10+
- PostgreSQL 15+
- Redis 7+

### Installation
```bash
# Clone repository
git clone <repo-url>
cd my-dynamic-website

# Install dependencies
npm install

# Setup environment
cp .env.example .env.local
# Edit .env.local with your values

# Initialize hooks
npx husky install

# Start development
npm run dev
```

**Frontend:** http://localhost:3000  
**Backend:** http://localhost:3001

## 📁 Project Structure

```
my-dynamic-website/
├── apps/
│   ├── web/          # Next.js frontend
│   └── api/          # Express backend
├── packages/
│   ├── shared/       # Shared types
│   ├── ui/           # UI components
│   └── config/       # Configuration
├── docs/
│   ├── prd.md        # Product requirements
│   ├── architecture.md # Technical design
│   └── stories/      # Development stories
├── .github/workflows/ # CI/CD
├── SETUP.md          # Installation guide
├── DEVELOPMENT.md    # Development workflow
└── DEPLOYMENT.md     # Deployment guide
```

## 📚 Documentation

- **[SETUP.md](./SETUP.md)** - Installation and local development
- **[DEVELOPMENT.md](./DEVELOPMENT.md)** - Development workflow
- **[DEPLOYMENT.md](./DEPLOYMENT.md)** - Deployment process
- **[docs/prd.md](./docs/prd.md)** - Product requirements
- **[docs/architecture.md](./docs/architecture.md)** - Technical architecture
- **[docs/stories/](./docs/stories/)** - Development stories

## 🛠️ Development

### Common Commands
```bash
npm run dev          # Start all services
npm run dev:web      # Frontend only
npm run dev:api      # Backend only
npm run build        # Build for production
npm run test         # Run tests
npm run lint         # Check code quality
npm run format       # Auto-format code
npm run type-check   # TypeScript validation
```

### Code Quality
- **ESLint:** Linting and code standards
- **Prettier:** Code formatting
- **TypeScript:** Type safety
- **Husky:** Pre-commit hooks
- **Tests:** Jest + Vitest

## 🔄 Git Workflow

1. Create feature branch: `git checkout -b feature/story-name`
2. Make changes and commit: `git commit -m "feat: description"`
3. Pre-commit hooks auto-lint and format
4. Push and create PR: `git push origin feature/story-name`
5. Merge after review: `git merge --squash`

## 🚢 Deployment

### Frontend (Vercel)
```bash
git push origin main  # Auto-deploys to production
git push origin develop  # Auto-deploys to staging
```

### Backend (AWS ECS)
```bash
# Automatic deployment via GitHub Actions
# Push to main/develop triggers CI/CD pipeline
```

## 📊 Tech Stack

| Layer | Technology | Version |
|-------|-----------|---------|
| Frontend | Next.js | 14.x |
| Backend | Express.js | 4.x |
| Language | TypeScript | 5.x |
| Database | PostgreSQL | 15.x |
| Cache | Redis | 7.x |
| Animation | GSAP | 3.x |
| 3D | Three.js | Latest |
| Styling | Tailwind CSS | 3.x |
| Monorepo | Turborepo | Latest |
| CI/CD | GitHub Actions | - |

## 🎯 Implementation Status

### Story 1.1: Project Setup ✅ COMPLETE
- Monorepo configured
- Code quality tools setup
- CI/CD pipeline ready
- Documentation complete

### Stories 1.2-1.5: Ready for Development ⏳
- Backend API Foundation (1.2)
- Frontend Setup (1.3)
- Content Management (1.4)
- Homepage MVP (1.5)

### Stories 2.1-6.1: Queued ⏳
- Interactive animations (2.1-2.2)
- Portfolio system (3.1)
- Multi-purpose pages (4.1-4.2)
- Admin dashboard (5.1)
- Live content (6.1)

## 🔐 Security

- Environment variables: Never commit secrets
- All env vars accessed via `packages/config/src/env.ts`
- HTTPS enforced in production
- JWT authentication with httpOnly cookies
- Rate limiting on API endpoints
- CORS properly configured

## 📈 Performance Targets

- **Frontend:** < 1.5s load time, 60 FPS animations
- **Backend:** < 200ms response time
- **Database:** Optimized queries with indexes
- **Lighthouse:** > 90 score

## 🤝 Contributing

1. Read [DEVELOPMENT.md](./DEVELOPMENT.md)
2. Follow coding standards in [docs/architecture.md](./docs/architecture.md)
3. Write tests for new features
4. Ensure all tests pass before pushing
5. Create PR with clear description

## 📞 Support

For issues or questions:
1. Check documentation
2. Review development stories
3. Check GitHub issues
4. Contact development team

## 📝 License

MIT License - See LICENSE file for details

---

**Created:** Nov 23, 2025  
**Status:** Foundation Complete - Ready for Phase 2  
**Next Steps:** Implement Stories 1.2-1.5 (Backend & Frontend Setup)
