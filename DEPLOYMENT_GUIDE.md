# Production Deployment Guide

**Status:** Ready for Deployment  
**Last Updated:** Nov 24, 2025  
**Target Platforms:** Vercel (Frontend) + Railway/Render (Backend)

---

## 🚀 Quick Start Deployment (15 minutes)

### Prerequisites
- GitHub account
- Vercel account (free)
- Railway or Render account (free tier available)
- Domain name (optional)

---

## 📋 Deployment Checklist

### Pre-Deployment
- [ ] All tests passing
- [ ] Environment variables configured
- [ ] No console errors
- [ ] Build succeeds locally
- [ ] API endpoints tested

### Frontend Deployment (Vercel)
- [ ] Push code to GitHub
- [ ] Connect GitHub to Vercel
- [ ] Configure environment variables
- [ ] Deploy
- [ ] Test live URL

### Backend Deployment (Railway/Render)
- [ ] Configure environment variables
- [ ] Set up database (optional)
- [ ] Deploy
- [ ] Test API endpoints
- [ ] Configure domain

### Post-Deployment
- [ ] Monitor logs
- [ ] Test all features
- [ ] Set up error tracking
- [ ] Configure analytics

---

## 🌐 Frontend Deployment (Vercel)

### Step 1: Push to GitHub

```bash
# Initialize git (if not already done)
git init
git add .
git commit -m "Initial commit: Dynamic personal website"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/my-dynamic-website.git
git push -u origin main
```

### Step 2: Connect to Vercel

1. Go to [vercel.com](https://vercel.com)
2. Click "New Project"
3. Select "Import Git Repository"
4. Choose your GitHub repository
5. Click "Import"

### Step 3: Configure Environment Variables

In Vercel dashboard, go to Settings → Environment Variables:

```
NEXT_PUBLIC_API_URL=https://your-api-domain.com/api
```

### Step 4: Deploy

1. Click "Deploy"
2. Wait for build to complete
3. Get your Vercel URL (e.g., `my-dynamic-website.vercel.app`)

### Step 5: Custom Domain (Optional)

1. Go to Settings → Domains
2. Add your custom domain
3. Update DNS records as instructed
4. Wait for DNS propagation (5-30 minutes)

---

## 🔧 Backend Deployment (Railway)

### Step 1: Prepare Backend

```bash
# Create Dockerfile for backend
cat > apps/api/Dockerfile << 'EOF'
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm ci --only=production

COPY . .

EXPOSE 3001

CMD ["npm", "start"]
EOF
```

### Step 2: Create Railway Project

1. Go to [railway.app](https://railway.app)
2. Click "New Project"
3. Select "Deploy from GitHub"
4. Choose your repository
5. Select the `apps/api` directory as root

### Step 3: Configure Environment Variables

In Railway dashboard, go to Variables:

```
NODE_ENV=production
PORT=3001
JWT_SECRET=your-secret-key-here
DATABASE_URL=postgresql://user:password@host:port/dbname
TMDB_API_KEY=your-tmdb-key
STRIPE_SECRET_KEY=your-stripe-key
```

### Step 4: Deploy

1. Railway auto-deploys on push
2. Monitor deployment in dashboard
3. Get your Railway URL (e.g., `my-api.up.railway.app`)

### Step 5: Update Frontend

Update `apps/web/.env.local`:

```
NEXT_PUBLIC_API_URL=https://my-api.up.railway.app/api
```

Redeploy frontend on Vercel.

---

## 🗄️ Database Setup (Optional - For Production)

### PostgreSQL on Railway

1. In Railway project, click "Add Service"
2. Select "PostgreSQL"
3. Copy connection string
4. Add to environment variables as `DATABASE_URL`

### Update Backend to Use Database

```bash
# Install database driver
npm install pg

# Run migrations (when ready)
npm run migrate
```

---

## 🔐 Environment Variables

### Frontend (.env.local)
```
NEXT_PUBLIC_API_URL=https://your-api-domain.com/api
```

### Backend (.env.local)
```
NODE_ENV=production
PORT=3001
JWT_SECRET=your-super-secret-key-min-32-chars
JWT_EXPIRY=3600
REFRESH_TOKEN_EXPIRY=604800
DATABASE_URL=postgresql://user:pass@host/db
TMDB_API_KEY=your-tmdb-api-key
STRIPE_SECRET_KEY=sk_live_your_key
STRIPE_WEBHOOK_SECRET=whsec_your_key
SENDGRID_API_KEY=SG.your_key
```

---

## 📊 Deployment Platforms Comparison

| Platform | Frontend | Backend | Database | Cost |
|----------|----------|---------|----------|------|
| **Vercel** | ✅ Excellent | ⚠️ Limited | ❌ No | Free-$20/mo |
| **Railway** | ✅ Good | ✅ Excellent | ✅ Yes | Free-$5/mo |
| **Render** | ✅ Good | ✅ Excellent | ✅ Yes | Free-$7/mo |
| **AWS** | ✅ Complex | ✅ Powerful | ✅ Yes | Varies |

**Recommended:** Vercel (Frontend) + Railway (Backend)

---

## 🧪 Post-Deployment Testing

### Frontend Tests
```bash
# Test homepage loads
curl https://your-domain.com

# Test API connectivity
curl https://your-domain.com/api/health
```

### Backend Tests
```bash
# Test health endpoint
curl https://your-api-domain.com/api/health

# Test movies endpoint
curl https://your-api-domain.com/api/movies/trending

# Test auth endpoint
curl -X POST https://your-api-domain.com/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@example.com","password":"admin123"}'
```

---

## 📈 Monitoring & Logging

### Vercel
- Built-in analytics
- Error tracking
- Performance monitoring
- Go to Analytics tab

### Railway
- Real-time logs
- Deployment history
- Resource usage
- Go to Logs tab

### Error Tracking (Optional)
```bash
# Install Sentry
npm install @sentry/node

# Configure in backend
import * as Sentry from "@sentry/node";
Sentry.init({ dsn: process.env.SENTRY_DSN });
```

---

## 🔄 Continuous Deployment

### Automatic Deployments

**Vercel:** Auto-deploys on push to main
**Railway:** Auto-deploys on push to main

### Manual Deployments

```bash
# Vercel CLI
npm i -g vercel
vercel deploy --prod

# Railway CLI
npm i -g @railway/cli
railway deploy
```

---

## 🚨 Troubleshooting

### Frontend Won't Build
```bash
# Clear cache
rm -rf .next
npm run build

# Check for errors
npm run lint
```

### Backend Won't Start
```bash
# Check logs
railway logs

# Test locally
npm run dev

# Check environment variables
echo $DATABASE_URL
```

### API Connection Issues
```bash
# Test connectivity
curl https://your-api-domain.com/api/health

# Check CORS
# Verify API_URL in frontend .env.local
```

### Database Connection Failed
```bash
# Verify connection string
echo $DATABASE_URL

# Test connection
psql $DATABASE_URL -c "SELECT 1"
```

---

## 📝 Deployment Checklist - Final

### Before Going Live
- [ ] All tests passing locally
- [ ] No console errors/warnings
- [ ] Environment variables set
- [ ] API endpoints tested
- [ ] Frontend build succeeds
- [ ] Backend starts without errors

### After Deployment
- [ ] Frontend loads on Vercel
- [ ] Backend API responds
- [ ] Database connected (if used)
- [ ] Authentication works
- [ ] API calls succeed
- [ ] Error handling works
- [ ] Logging configured

### Monitoring
- [ ] Set up error alerts
- [ ] Monitor performance
- [ ] Check logs regularly
- [ ] Update dependencies monthly

---

## 🎯 Your Deployment URLs (After Setup)

```
Frontend: https://your-domain.vercel.app
Backend:  https://your-api.railway.app
API:      https://your-api.railway.app/api
```

---

## 📞 Support Resources

- **Vercel Docs:** https://vercel.com/docs
- **Railway Docs:** https://docs.railway.app
- **Next.js Deployment:** https://nextjs.org/docs/deployment
- **Express Deployment:** https://expressjs.com/en/advanced/best-practice-performance.html

---

## ✅ Deployment Status

| Component | Status | URL |
|-----------|--------|-----|
| Frontend | 🟡 Ready | TBD |
| Backend | 🟡 Ready | TBD |
| Database | 🟡 Optional | TBD |
| **Overall** | **🟡 Ready** | **TBD** |

---

**Next Steps:**
1. Push code to GitHub
2. Connect Vercel to GitHub
3. Deploy backend to Railway
4. Configure environment variables
5. Test all endpoints
6. Monitor logs

**Estimated Time:** 15-30 minutes

---

**Created by:** James (Full Stack Developer)  
**Date:** Nov 24, 2025
