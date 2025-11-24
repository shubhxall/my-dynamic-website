# Setup Guide - Personal Dynamic Website

## Prerequisites

- **Node.js:** v20.0.0 or higher
- **npm:** v10.0.0 or higher
- **Git:** Latest version
- **PostgreSQL:** v15.x (for local development)
- **Redis:** v7.x (for caching)

## Installation

### 1. Clone Repository
```bash
git clone <repository-url>
cd my-dynamic-website
```

### 2. Install Dependencies
```bash
npm install
```

This installs dependencies for the root, all apps (web, api), and all packages (shared, ui, config).

### 3. Setup Environment Variables
```bash
cp .env.example .env.local
```

Edit `.env.local` with your actual values:
- Database credentials
- API keys (Stripe, TMDB, Spotify)
- JWT secrets

### 4. Setup Pre-commit Hooks
```bash
npx husky install
```

This enables automatic linting and formatting before commits.

### 5. Initialize Database (Backend)
```bash
cd apps/api
npm run db:setup  # Creates tables and seeds data
```

## Development

### Start All Services
```bash
npm run dev
```

This starts:
- Frontend: http://localhost:3000
- Backend: http://localhost:3001
- Both with hot-reload

### Start Individual Services
```bash
npm run dev:web   # Frontend only
npm run dev:api   # Backend only
```

### Build for Production
```bash
npm run build
```

### Run Tests
```bash
npm run test
```

### Lint and Format
```bash
npm run lint      # Check for issues
npm run format    # Auto-format code
npm run type-check # TypeScript type checking
```

## Project Structure

```
my-dynamic-website/
├── apps/
│   ├── web/          # Next.js frontend (port 3000)
│   └── api/          # Express backend (port 3001)
├── packages/
│   ├── shared/       # Shared types and utilities
│   ├── ui/           # Shared UI components
│   └── config/       # Configuration (env, eslint, etc.)
├── docs/
│   ├── prd.md        # Product Requirements
│   ├── architecture.md # Technical Architecture
│   └── stories/      # Development stories
├── .github/
│   └── workflows/    # CI/CD pipelines
└── turbo.json        # Monorepo configuration
```

## Troubleshooting

### Port Already in Use
```bash
# Kill process on port 3000
lsof -ti:3000 | xargs kill -9

# Kill process on port 3001
lsof -ti:3001 | xargs kill -9
```

### Database Connection Issues
- Ensure PostgreSQL is running
- Check DATABASE_URL in .env.local
- Verify credentials are correct

### Redis Connection Issues
- Ensure Redis is running
- Check REDIS_URL in .env.local
- Default: redis://localhost:6379

### Dependencies Not Installing
```bash
rm -rf node_modules package-lock.json
npm install
```

## Next Steps

1. Review the [Architecture](./docs/architecture.md) document
2. Check the [Development Stories](./docs/stories/) for implementation tasks
3. Start with Story 1.1 (already completed - setup)
4. Follow the development workflow in DEVELOPMENT.md
