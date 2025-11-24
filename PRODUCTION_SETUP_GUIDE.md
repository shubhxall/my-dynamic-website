# Production Setup & Deployment Guide

**Complete guide for deploying to production with all enhancements**

---

## 📋 Table of Contents

1. [Quick Start Script](#quick-start-script)
2. [GitHub Actions CI/CD](#github-actions-cicd)
3. [Database Migration](#database-migration)
4. [Monitoring Setup](#monitoring-setup)
5. [Deployment Verification](#deployment-verification)

---

## 🚀 Quick Start Script

### What It Does

The `deploy.sh` script automates the entire deployment process:

- ✅ Checks prerequisites (Git, Node.js, npm)
- ✅ Verifies git repository
- ✅ Runs tests and linting
- ✅ Builds frontend and backend
- ✅ Pushes to GitHub
- ✅ Deploys to Vercel (frontend)
- ✅ Deploys to Railway (backend)

### Usage

```bash
# Make script executable
chmod +x deploy.sh

# Deploy everything
./deploy.sh all

# Deploy only frontend
./deploy.sh frontend

# Deploy only backend
./deploy.sh backend
```

### Environment Variables Required

```bash
# For Vercel
export VERCEL_TOKEN=your-vercel-token
export VERCEL_ORG_ID=your-org-id
export VERCEL_PROJECT_ID=your-project-id

# For Railway
export RAILWAY_TOKEN=your-railway-token
```

### Getting Tokens

**Vercel Token:**
1. Go to https://vercel.com/account/tokens
2. Create new token
3. Copy and save

**Railway Token:**
1. Go to https://railway.app/account/tokens
2. Create new token
3. Copy and save

---

## 🔄 GitHub Actions CI/CD

### What It Does

Automated testing and deployment on every push:

- ✅ Linting & type checking
- ✅ Unit tests
- ✅ Build verification
- ✅ Security scanning
- ✅ Performance checks
- ✅ Auto-deployment to production

### Setup

1. **Create GitHub Secrets**

Go to Settings → Secrets and variables → Actions:

```
VERCEL_TOKEN          = your-vercel-token
VERCEL_ORG_ID         = your-org-id
VERCEL_PROJECT_ID     = your-project-id
RAILWAY_TOKEN         = your-railway-token
SNYK_TOKEN            = your-snyk-token (optional)
```

2. **Workflow File**

The workflow is already configured in `.github/workflows/ci-cd.yml`

3. **Trigger Deployment**

```bash
git push origin main
```

Deployment automatically starts!

### Workflow Stages

```
1. Lint & Type Check (5 min)
   ↓
2. Unit Tests (5 min)
   ↓
3. Build Frontend (5 min)
   ↓
4. Build Backend (5 min)
   ↓
5. Deploy Frontend (3 min)
   ↓
6. Deploy Backend (3 min)
   ↓
7. Security Scan (5 min)
   ↓
8. Performance Check (3 min)
```

**Total Time:** ~30 minutes

### Monitoring Workflow

1. Go to GitHub repository
2. Click "Actions" tab
3. View workflow runs
4. Click on run to see details

---

## 🗄️ Database Migration

### What It Does

Manages database schema changes:

- ✅ Creates tables
- ✅ Creates indexes
- ✅ Sets up triggers
- ✅ Tracks migration history
- ✅ Rollback support

### Initial Setup

1. **Create PostgreSQL Database**

```bash
# Using Railway
# 1. Go to railway.app
# 2. Add PostgreSQL service
# 3. Copy connection string
```

2. **Set DATABASE_URL**

```bash
export DATABASE_URL="postgresql://user:password@host:port/database"
```

3. **Install Dependencies**

```bash
npm install pg
npm install --save-dev @types/pg
```

4. **Run Migrations**

```bash
# Compile TypeScript
npm run build --workspace=apps/api

# Run migrations
npm run migrate --workspace=apps/api
```

### Migration Files

Located in `apps/api/src/migrations/`:

- `001_initial_schema.sql` - Initial database schema
- `migrate.ts` - Migration runner

### Creating New Migrations

1. Create file: `apps/api/src/migrations/002_add_new_table.sql`

```sql
-- Migration: Add new table
CREATE TABLE IF NOT EXISTS new_table (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_new_table_name ON new_table(name);
```

2. Run migrations:

```bash
npm run migrate --workspace=apps/api
```

### Database Schema

**Tables Created:**
- `users` - Admin users
- `projects` - Portfolio projects
- `pages` - Dynamic pages
- `transactions` - Payment transactions
- `movies_cache` - TMDB cache
- `audit_logs` - Activity logs
- `migrations` - Migration history

---

## 📊 Monitoring Setup

### Sentry (Backend Error Tracking)

**Setup:**

1. Create account at https://sentry.io
2. Create new project (Node.js)
3. Get DSN

**Configure:**

```bash
export SENTRY_DSN="https://key@sentry.io/project-id"
```

**Usage:**

```typescript
import { initSentry, captureException } from './config/sentry';

// Initialize
initSentry();

// Capture errors
try {
  // code
} catch (error) {
  captureException(error as Error, { context: 'login' });
}
```

**Features:**
- ✅ Error tracking
- ✅ Performance monitoring
- ✅ Release tracking
- ✅ Alerts

### LogRocket (Frontend Session Replay)

**Setup:**

1. Create account at https://logrocket.com
2. Create new project
3. Get app ID

**Configure:**

```bash
export NEXT_PUBLIC_LOGROCKET_ID="your-app-id"
```

**Usage:**

```typescript
import { initLogRocket, setUser } from './config/logRocket';

// Initialize
initLogRocket();

// Set user
setUser('user-id', { name: 'John', email: 'john@example.com' });

// Capture errors
try {
  // code
} catch (error) {
  captureException(error as Error);
}
```

**Features:**
- ✅ Session replay
- ✅ User identification
- ✅ Network monitoring
- ✅ Console logs

### Vercel Analytics

**Setup:**

1. Go to Vercel dashboard
2. Select project
3. Go to Analytics
4. Enable Web Analytics

**Metrics:**
- ✅ Page views
- ✅ Response times
- ✅ Core Web Vitals
- ✅ User interactions

### Railway Logs

**Access:**

1. Go to railway.app
2. Select project
3. Click "Logs" tab
4. View real-time logs

**Features:**
- ✅ Real-time logs
- ✅ Deployment history
- ✅ Resource usage
- ✅ Error tracking

---

## ✅ Deployment Verification

### Pre-Deployment Checklist

```bash
# 1. Run tests
npm run test

# 2. Run linting
npm run lint

# 3. Build frontend
npm run build --workspace=apps/web

# 4. Build backend
npm run build --workspace=apps/api

# 5. Check environment variables
echo $DATABASE_URL
echo $SENTRY_DSN
echo $NEXT_PUBLIC_LOGROCKET_ID
```

### Post-Deployment Tests

```bash
# 1. Test frontend
curl https://your-domain.vercel.app

# 2. Test backend health
curl https://your-api.railway.app/api/health

# 3. Test API endpoints
curl https://your-api.railway.app/api/movies/trending

# 4. Test authentication
curl -X POST https://your-api.railway.app/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@example.com","password":"admin123"}'
```

### Monitoring Checklist

- [ ] Sentry dashboard shows no errors
- [ ] LogRocket capturing sessions
- [ ] Vercel analytics showing traffic
- [ ] Railway logs showing normal operation
- [ ] Database migrations completed
- [ ] All API endpoints responding
- [ ] Frontend loads without errors
- [ ] Authentication working

---

## 🔐 Security Checklist

- [ ] No hardcoded secrets in code
- [ ] Environment variables configured
- [ ] HTTPS enforced
- [ ] CORS properly configured
- [ ] Rate limiting enabled
- [ ] Input validation working
- [ ] Error messages don't leak info
- [ ] Database backups configured
- [ ] Monitoring alerts set up
- [ ] Security headers configured

---

## 📈 Performance Optimization

### Frontend

```bash
# Check bundle size
npm run build --workspace=apps/web
du -sh apps/web/.next

# Lighthouse audit
npm install -g lighthouse
lighthouse https://your-domain.vercel.app
```

### Backend

```bash
# Monitor response times
curl -w "@curl-format.txt" -o /dev/null -s https://your-api.railway.app/api/health

# Check database query performance
# Use Railway logs to monitor slow queries
```

---

## 🚨 Troubleshooting

### Deployment Fails

```bash
# Check logs
./deploy.sh all 2>&1 | tee deployment.log

# Verify prerequisites
node --version
npm --version
git --version

# Check environment variables
env | grep -E "VERCEL|RAILWAY|DATABASE"
```

### Database Migration Fails

```bash
# Check connection
psql $DATABASE_URL -c "SELECT 1"

# Check migration status
npm run migrate --workspace=apps/api

# View migration logs
tail -f migration.log
```

### API Not Responding

```bash
# Check Railway logs
railway logs

# Test locally
npm run dev --workspace=apps/api

# Check environment variables
echo $DATABASE_URL
echo $JWT_SECRET
```

---

## 📞 Support Resources

- **Vercel Docs:** https://vercel.com/docs
- **Railway Docs:** https://docs.railway.app
- **Sentry Docs:** https://docs.sentry.io
- **LogRocket Docs:** https://docs.logrocket.com
- **PostgreSQL Docs:** https://www.postgresql.org/docs

---

## 🎯 Next Steps

1. **Set up GitHub secrets** (5 min)
2. **Configure monitoring** (10 min)
3. **Run database migrations** (5 min)
4. **Execute deployment script** (30 min)
5. **Verify everything works** (10 min)

**Total Time:** ~60 minutes

---

**Status:** ✅ READY FOR PRODUCTION

All tools configured and ready to deploy!
