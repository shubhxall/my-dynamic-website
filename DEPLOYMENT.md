# Deployment Guide

## Environments

| Environment | Frontend | Backend | Database | Purpose |
|-------------|----------|---------|----------|---------|
| Development | localhost:3000 | localhost:3001 | Local PostgreSQL | Local development |
| Staging | staging.yourdomain.com | api-staging.yourdomain.com | AWS RDS Staging | Pre-production testing |
| Production | yourdomain.com | api.yourdomain.com | AWS RDS Production | Live environment |

## Frontend Deployment (Vercel)

### Prerequisites
- Vercel account
- GitHub repository connected to Vercel
- Environment variables configured in Vercel dashboard

### Automatic Deployment
```bash
# Push to main branch
git push origin main
# Vercel automatically deploys to production

# Push to develop branch
git push origin develop
# Vercel automatically deploys to staging
```

### Manual Deployment
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy to production
vercel --prod

# Deploy to staging
vercel
```

### Environment Variables
Set in Vercel dashboard:
- `NEXT_PUBLIC_API_URL`: Backend API URL

## Backend Deployment (AWS ECS)

### Prerequisites
- AWS account with ECS access
- Docker installed locally
- AWS CLI configured
- ECR repository created

### Build Docker Image
```bash
cd apps/api

# Build image
docker build -t my-dynamic-website-api:latest .

# Tag for ECR
docker tag my-dynamic-website-api:latest <aws-account-id>.dkr.ecr.<region>.amazonaws.com/my-dynamic-website-api:latest
```

### Push to ECR
```bash
# Login to ECR
aws ecr get-login-password --region <region> | docker login --username AWS --password-stdin <aws-account-id>.dkr.ecr.<region>.amazonaws.com

# Push image
docker push <aws-account-id>.dkr.ecr.<region>.amazonaws.com/my-dynamic-website-api:latest
```

### Deploy to ECS
```bash
# Update ECS service with new image
aws ecs update-service \
  --cluster my-dynamic-website-cluster \
  --service my-dynamic-website-api \
  --force-new-deployment
```

### Automatic Deployment (GitHub Actions)
Push to main branch triggers:
1. Build Docker image
2. Push to ECR
3. Update ECS service
4. Verify deployment

## Database Migrations

### Create Migration
```bash
cd apps/api
npm run db:migrate:create -- --name migration_name
```

### Run Migrations
```bash
npm run db:migrate:up
```

### Rollback Migration
```bash
npm run db:migrate:down
```

## Monitoring

### Frontend (Vercel)
- Analytics: Vercel Dashboard
- Performance: Vercel Analytics
- Errors: Sentry integration

### Backend (AWS)
- CloudWatch Logs
- CloudWatch Alarms
- X-Ray tracing
- Sentry error tracking

### Database
- AWS RDS monitoring
- Query performance insights
- Backup and recovery

## Scaling

### Frontend
- Vercel automatically scales
- CDN caching optimized
- Edge functions for dynamic content

### Backend
- ECS auto-scaling based on CPU/memory
- Load balancer distributes traffic
- Database read replicas for scaling

### Database
- RDS Multi-AZ for high availability
- Read replicas for read scaling
- Automated backups

## Rollback

### Frontend Rollback
```bash
# Vercel dashboard → Deployments → Select previous version → Promote
```

### Backend Rollback
```bash
# Revert to previous Docker image
aws ecs update-service \
  --cluster my-dynamic-website-cluster \
  --service my-dynamic-website-api \
  --force-new-deployment \
  --image my-dynamic-website-api:previous-tag
```

## Disaster Recovery

### Backup Strategy
- Database: Automated daily backups (AWS RDS)
- Code: Git repository (GitHub)
- Assets: S3 versioning enabled

### Recovery Process
1. Restore database from backup
2. Redeploy application
3. Verify functionality
4. Monitor for issues

## Security

### SSL/TLS
- Vercel: Automatic SSL certificates
- AWS: ACM certificates for ECS

### Secrets Management
- Environment variables in Vercel dashboard
- AWS Secrets Manager for backend secrets
- Never commit secrets to Git

### Access Control
- GitHub branch protection rules
- IAM roles for AWS access
- Vercel team permissions

## Monitoring Checklist

Before deploying to production:
- [ ] All tests passing
- [ ] Code review approved
- [ ] Environment variables configured
- [ ] Database migrations tested
- [ ] Performance benchmarks met
- [ ] Security scan passed
- [ ] Monitoring alerts configured
- [ ] Rollback plan documented

## Support

For deployment issues:
1. Check GitHub Actions logs
2. Review Vercel deployment logs
3. Check AWS CloudWatch logs
4. Review Sentry error tracking
5. Contact DevOps team
