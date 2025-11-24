# Production Deployment Checklist

**Date:** Nov 24, 2025  
**Status:** Ready for Deployment  
**Estimated Time:** 30 minutes

---

## ✅ Pre-Deployment Verification

### Code Quality
- [ ] All tests passing: `npm run test`
- [ ] No linting errors: `npm run lint`
- [ ] No TypeScript errors: `npm run type-check`
- [ ] Build succeeds: `npm run build`
- [ ] No console errors in dev mode

### Security
- [ ] No hardcoded secrets in code
- [ ] Environment variables configured
- [ ] JWT secret is strong (32+ chars)
- [ ] CORS configured correctly
- [ ] HTTPS enforced in production
- [ ] No sensitive data in logs

### Performance
- [ ] Frontend Lighthouse score > 80
- [ ] API response time < 200ms
- [ ] Database queries optimized
- [ ] Images optimized
- [ ] Code splitting enabled

### Testing
- [ ] Unit tests passing
- [ ] Integration tests passing
- [ ] API endpoints tested
- [ ] Authentication flow tested
- [ ] Error handling tested

---

## 🚀 Deployment Steps

### Step 1: GitHub Setup (5 min)
```bash
# Initialize git
git init
git add .
git commit -m "Production deployment"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/my-dynamic-website.git
git push -u origin main
```
- [ ] Code pushed to GitHub
- [ ] Repository is public/private as desired

### Step 2: Frontend Deployment - Vercel (5 min)
```bash
# Option A: Via Vercel Dashboard
# 1. Go to vercel.com
# 2. Click "New Project"
# 3. Import from GitHub
# 4. Select repository
# 5. Click "Deploy"

# Option B: Via Vercel CLI
npm i -g vercel
vercel --prod
```
- [ ] Vercel project created
- [ ] GitHub connected
- [ ] Build succeeds
- [ ] Frontend URL obtained

### Step 3: Configure Frontend Environment (2 min)
In Vercel Dashboard → Settings → Environment Variables:
```
NEXT_PUBLIC_API_URL = https://your-api-domain.com/api
```
- [ ] Environment variables set
- [ ] Redeploy triggered

### Step 4: Backend Deployment - Railway (10 min)
```bash
# Option A: Via Railway Dashboard
# 1. Go to railway.app
# 2. Click "New Project"
# 3. Select "Deploy from GitHub"
# 4. Choose repository
# 5. Select apps/api as root

# Option B: Via Railway CLI
npm i -g @railway/cli
railway login
railway init
railway deploy
```
- [ ] Railway project created
- [ ] GitHub connected
- [ ] Build succeeds
- [ ] Backend URL obtained

### Step 5: Configure Backend Environment (3 min)
In Railway Dashboard → Variables:
```
NODE_ENV=production
PORT=3001
JWT_SECRET=your-secret-key-here
TMDB_API_KEY=your-key
STRIPE_SECRET_KEY=your-key
```
- [ ] All environment variables set
- [ ] Deployment triggered
- [ ] Backend running

### Step 6: Update Frontend API URL (2 min)
```bash
# Update .env.local in Vercel
NEXT_PUBLIC_API_URL=https://your-railway-url.railway.app/api
```
- [ ] Frontend redeployed
- [ ] API URL updated

---

## 🧪 Post-Deployment Testing

### Frontend Tests
```bash
# Test homepage
curl https://your-vercel-url.vercel.app

# Test API connectivity
curl https://your-vercel-url.vercel.app/api/health
```
- [ ] Homepage loads
- [ ] No 404 errors
- [ ] Styles load correctly
- [ ] Images display

### Backend Tests
```bash
# Test health endpoint
curl https://your-railway-url.railway.app/api/health

# Test movies endpoint
curl https://your-railway-url.railway.app/api/movies/trending

# Test auth endpoint
curl -X POST https://your-railway-url.railway.app/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@example.com","password":"admin123"}'
```
- [ ] Health check passes
- [ ] Movies endpoint works
- [ ] Auth endpoint works
- [ ] Response times acceptable

### Full Feature Tests
- [ ] Homepage displays correctly
- [ ] Navigation works
- [ ] Animations play
- [ ] Login form works
- [ ] API calls succeed
- [ ] Error handling works
- [ ] Images load
- [ ] Mobile responsive

---

## 📊 Monitoring Setup

### Vercel Analytics
- [ ] Go to Analytics tab
- [ ] Enable Web Analytics
- [ ] Monitor performance
- [ ] Set up alerts

### Railway Logs
- [ ] Go to Logs tab
- [ ] Monitor for errors
- [ ] Check deployment history
- [ ] Review resource usage

### Error Tracking (Optional)
- [ ] Set up Sentry account
- [ ] Add SENTRY_DSN to environment
- [ ] Test error reporting
- [ ] Configure alerts

---

## 🔐 Security Verification

### Frontend Security
- [ ] HTTPS enforced
- [ ] No console errors
- [ ] CSP headers set
- [ ] X-Frame-Options set

### Backend Security
- [ ] No sensitive data in logs
- [ ] Rate limiting enabled
- [ ] CORS properly configured
- [ ] Input validation working
- [ ] Authentication required for protected routes

### API Security
- [ ] JWT validation working
- [ ] Refresh token flow working
- [ ] Rate limiting working
- [ ] Error messages don't leak info

---

## 📈 Performance Verification

### Frontend Performance
- [ ] Lighthouse score > 80
- [ ] First Contentful Paint < 2s
- [ ] Largest Contentful Paint < 3s
- [ ] Cumulative Layout Shift < 0.1

### Backend Performance
- [ ] API response time < 200ms
- [ ] Database queries < 100ms
- [ ] Cache hit rate > 90%
- [ ] Error rate < 0.1%

---

## 🎯 Final Checks

### Before Going Live
- [ ] All tests passing
- [ ] No console errors
- [ ] Performance acceptable
- [ ] Security verified
- [ ] Monitoring configured
- [ ] Backups configured
- [ ] Team notified

### After Going Live
- [ ] Monitor logs for 24 hours
- [ ] Check error rates
- [ ] Verify all features work
- [ ] Get user feedback
- [ ] Document any issues
- [ ] Plan next updates

---

## 📞 Rollback Plan

If something goes wrong:

### Frontend Rollback
```bash
# Vercel automatically keeps previous deployments
# Go to Deployments tab and click "Promote to Production"
```

### Backend Rollback
```bash
# Railway keeps deployment history
# Go to Deployments tab and select previous version
```

---

## 📋 Post-Deployment Tasks

### Immediate (Day 1)
- [ ] Monitor error logs
- [ ] Test all features
- [ ] Verify performance
- [ ] Check user feedback

### Short Term (Week 1)
- [ ] Set up automated backups
- [ ] Configure monitoring alerts
- [ ] Document deployment process
- [ ] Plan next features

### Medium Term (Month 1)
- [ ] Optimize performance
- [ ] Add analytics
- [ ] Implement caching
- [ ] Plan database migration

---

## ✅ Deployment Sign-Off

| Item | Status | Date | Notes |
|------|--------|------|-------|
| Code Review | ⬜ | - | - |
| Tests Passing | ⬜ | - | - |
| Security Check | ⬜ | - | - |
| Performance OK | ⬜ | - | - |
| Frontend Deploy | ⬜ | - | - |
| Backend Deploy | ⬜ | - | - |
| Testing Complete | ⬜ | - | - |
| **APPROVED** | ⬜ | - | - |

---

## 🎉 Deployment Complete!

**Frontend URL:** https://your-domain.vercel.app  
**Backend URL:** https://your-api.railway.app  
**API Endpoint:** https://your-api.railway.app/api  

**Status:** ✅ Live in Production

---

**Deployed by:** James (Full Stack Developer)  
**Date:** Nov 24, 2025  
**Next Review:** 24 hours post-deployment
