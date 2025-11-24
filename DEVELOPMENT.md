# Development Workflow

## Daily Development

### Start Your Day
```bash
# Pull latest changes
git pull origin main

# Install any new dependencies
npm install

# Start development servers
npm run dev
```

### Code Quality

Before committing, ensure code quality:
```bash
npm run lint      # Check for linting issues
npm run format    # Auto-format code
npm run type-check # Check TypeScript types
npm run test      # Run tests
```

### Git Workflow

1. **Create Feature Branch**
   ```bash
   git checkout -b feature/story-1-2-backend-setup
   ```

2. **Make Changes**
   - Follow coding standards in docs/architecture.md
   - Write tests for new functionality
   - Update relevant documentation

3. **Commit Changes**
   ```bash
   git add .
   git commit -m "feat: implement backend API foundation"
   ```
   Pre-commit hooks will automatically lint and format

4. **Push and Create PR**
   ```bash
   git push origin feature/story-1-2-backend-setup
   ```
   Create Pull Request on GitHub

5. **Code Review**
   - Address review comments
   - Ensure CI/CD passes
   - Get approval before merging

6. **Merge**
   ```bash
   git merge --squash feature/story-1-2-backend-setup
   git push origin main
   ```

## Testing

### Run All Tests
```bash
npm run test
```

### Run Tests for Specific Package
```bash
npm run test --filter=web    # Frontend tests
npm run test --filter=api    # Backend tests
```

### Watch Mode (Auto-run on changes)
```bash
npm run test -- --watch
```

### Coverage Report
```bash
npm run test -- --coverage
```

## Debugging

### Frontend Debugging
- Open http://localhost:3000 in browser
- Use Chrome DevTools (F12)
- Check Network, Console, and Sources tabs

### Backend Debugging
- Use VS Code debugger with launch configuration
- Add breakpoints in code
- Check logs in terminal

### View Logs
```bash
# Backend logs
cd apps/api && npm run dev

# Frontend logs
cd apps/web && npm run dev
```

## Performance Optimization

### Frontend
- Use Lighthouse (Chrome DevTools) to audit
- Check bundle size: `npm run build`
- Optimize images: use WebP format
- Code split: use dynamic imports

### Backend
- Monitor database queries
- Check Redis cache hit rate
- Profile with Node.js profiler
- Use APM tools (optional)

## Deployment

### Staging Deployment
```bash
git push origin develop
# Automatically deploys to staging via GitHub Actions
```

### Production Deployment
```bash
git push origin main
# Automatically deploys to production via GitHub Actions
```

### Manual Deployment
```bash
# Frontend (Vercel)
npm run build:web
# Vercel auto-deploys on push

# Backend (AWS ECS)
npm run build:api
# Push Docker image to ECR
# Update ECS service
```

## Common Tasks

### Add New Package
```bash
mkdir packages/my-package
cd packages/my-package
npm init -y
# Update root package.json workspaces
```

### Add New App
```bash
mkdir apps/my-app
cd apps/my-app
npm init -y
# Update root package.json workspaces
```

### Update Dependencies
```bash
npm update
npm audit fix  # Fix security vulnerabilities
```

### Clean Build
```bash
rm -rf node_modules dist build .next
npm install
npm run build
```

## Troubleshooting

### Hot Reload Not Working
- Restart dev server: `npm run dev`
- Check file permissions
- Clear cache: `rm -rf .next`

### Tests Failing
- Run `npm run lint` to check for issues
- Check test output for specific errors
- Review recent changes

### Build Failures
- Check error messages carefully
- Ensure all dependencies are installed
- Try clean build: `npm run build` after `npm install`

## Resources

- [Architecture Documentation](./docs/architecture.md)
- [Development Stories](./docs/stories/)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [Next.js Documentation](https://nextjs.org/docs)
- [Express.js Documentation](https://expressjs.com/)
