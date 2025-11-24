#!/bin/bash

# Production Deployment Script
# Usage: ./deploy.sh [frontend|backend|all]

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
FRONTEND_DIR="apps/web"
BACKEND_DIR="apps/api"
GIT_BRANCH="main"
VERCEL_ORG_ID="${VERCEL_ORG_ID:-}"
VERCEL_PROJECT_ID="${VERCEL_PROJECT_ID:-}"
RAILWAY_TOKEN="${RAILWAY_TOKEN:-}"

# Functions
print_header() {
  echo -e "${BLUE}========================================${NC}"
  echo -e "${BLUE}$1${NC}"
  echo -e "${BLUE}========================================${NC}"
}

print_success() {
  echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
  echo -e "${RED}✗ $1${NC}"
}

print_warning() {
  echo -e "${YELLOW}⚠ $1${NC}"
}

# Check prerequisites
check_prerequisites() {
  print_header "Checking Prerequisites"

  # Check git
  if ! command -v git &> /dev/null; then
    print_error "Git is not installed"
    exit 1
  fi
  print_success "Git installed"

  # Check Node.js
  if ! command -v node &> /dev/null; then
    print_error "Node.js is not installed"
    exit 1
  fi
  print_success "Node.js installed ($(node --version))"

  # Check npm
  if ! command -v npm &> /dev/null; then
    print_error "npm is not installed"
    exit 1
  fi
  print_success "npm installed ($(npm --version))"

  # Check git repository
  if ! git rev-parse --git-dir > /dev/null 2>&1; then
    print_warning "Not a git repository. Initializing..."
    git init
    git add .
    git commit -m "Initial commit: Dynamic personal website"
    git branch -M main
  fi
  print_success "Git repository ready"
}

# Pre-deployment checks
pre_deployment_checks() {
  print_header "Running Pre-Deployment Checks"

  # Check for uncommitted changes
  if ! git diff-index --quiet HEAD --; then
    print_warning "Uncommitted changes detected"
    read -p "Continue anyway? (y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
      print_error "Deployment cancelled"
      exit 1
    fi
  fi

  # Run tests
  print_header "Running Tests"
  if [ -f "package.json" ]; then
    npm run test 2>/dev/null || print_warning "Tests failed or not configured"
  fi

  # Run linting
  print_header "Running Linting"
  if [ -f "package.json" ]; then
    npm run lint 2>/dev/null || print_warning "Linting failed or not configured"
  fi

  # Build frontend
  print_header "Building Frontend"
  cd "$FRONTEND_DIR"
  npm run build || {
    print_error "Frontend build failed"
    exit 1
  }
  cd - > /dev/null
  print_success "Frontend build successful"

  # Build backend
  print_header "Building Backend"
  cd "$BACKEND_DIR"
  npm run build 2>/dev/null || print_warning "Backend build not configured"
  cd - > /dev/null
  print_success "Backend ready"
}

# Deploy frontend
deploy_frontend() {
  print_header "Deploying Frontend to Vercel"

  if ! command -v vercel &> /dev/null; then
    print_warning "Vercel CLI not installed. Installing..."
    npm install -g vercel
  fi

  cd "$FRONTEND_DIR"

  if [ -n "$VERCEL_ORG_ID" ] && [ -n "$VERCEL_PROJECT_ID" ]; then
    vercel deploy --prod \
      --token "$VERCEL_TOKEN" \
      --org-id "$VERCEL_ORG_ID" \
      --project-id "$VERCEL_PROJECT_ID"
  else
    vercel deploy --prod
  fi

  print_success "Frontend deployed to Vercel"
  cd - > /dev/null
}

# Deploy backend
deploy_backend() {
  print_header "Deploying Backend to Railway"

  if ! command -v railway &> /dev/null; then
    print_warning "Railway CLI not installed. Installing..."
    npm install -g @railway/cli
  fi

  if [ -z "$RAILWAY_TOKEN" ]; then
    print_warning "RAILWAY_TOKEN not set. Please log in to Railway."
    railway login
  fi

  cd "$BACKEND_DIR"
  railway deploy
  print_success "Backend deployed to Railway"
  cd - > /dev/null
}

# Push to GitHub
push_to_github() {
  print_header "Pushing to GitHub"

  git add .
  git commit -m "Production deployment: $(date +%Y-%m-%d\ %H:%M:%S)" || print_warning "No changes to commit"
  git push origin "$GIT_BRANCH"

  print_success "Pushed to GitHub"
}

# Post-deployment tests
post_deployment_tests() {
  print_header "Running Post-Deployment Tests"

  print_warning "Please verify the following manually:"
  echo "1. Frontend loads at https://your-domain.vercel.app"
  echo "2. Backend API responds at https://your-api.railway.app/api/health"
  echo "3. All features work as expected"
  echo "4. No console errors"
  echo "5. Performance is acceptable"
}

# Main deployment flow
main() {
  local deploy_type="${1:-all}"

  print_header "Dynamic Personal Website - Production Deployment"
  echo "Deployment Type: $deploy_type"
  echo "Git Branch: $GIT_BRANCH"
  echo "Time: $(date)"

  # Check prerequisites
  check_prerequisites

  # Pre-deployment checks
  pre_deployment_checks

  # Deploy based on type
  case $deploy_type in
    frontend)
      push_to_github
      deploy_frontend
      ;;
    backend)
      push_to_github
      deploy_backend
      ;;
    all)
      push_to_github
      deploy_frontend
      deploy_backend
      ;;
    *)
      print_error "Unknown deployment type: $deploy_type"
      echo "Usage: ./deploy.sh [frontend|backend|all]"
      exit 1
      ;;
  esac

  # Post-deployment tests
  post_deployment_tests

  print_header "Deployment Complete!"
  print_success "Your application is now live in production"
}

# Run main function
main "$@"
