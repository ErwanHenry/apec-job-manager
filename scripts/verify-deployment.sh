#!/bin/bash

echo "🔍 Vérification du déploiement APEC Job Manager"
echo ""

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

# URL de l'application
APP_URL="https://apec-job-manager.vercel.app"

# Test 1: Health check
echo -e "${BLUE}Test 1: API Health Check...${NC}"
HEALTH_RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" "$APP_URL/api/health")

if [ "$HEALTH_RESPONSE" = "200" ]; then
    echo -e "${GREEN}✅ API Health: OK${NC}"
else
    echo -e "${RED}❌ API Health: FAILED (HTTP $HEALTH_RESPONSE)${NC}"
fi

# Test 2: Page d'accueil
echo ""
echo -e "${BLUE}Test 2: Page d'accueil...${NC}"
HOME_RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" "$APP_URL")

if [ "$HOME_RESPONSE" = "200" ]; then
    echo -e "${GREEN}✅ Page d'accueil: OK${NC}"
else
    echo -e "${RED}❌ Page d'accueil: FAILED (HTTP $HOME_RESPONSE)${NC}"
fi

# Test 3: Page de login
echo ""
echo -e "${BLUE}Test 3: Page de login...${NC}"
LOGIN_RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" "$APP_URL/auth/login")

if [ "$LOGIN_RESPONSE" = "200" ]; then
    echo -e "${GREEN}✅ Page de login: OK${NC}"
else
    echo -e "${RED}❌ Page de login: FAILED (HTTP $LOGIN_RESPONSE)${NC}"
fi

# Résumé
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}Résumé de la vérification${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "URL de l'application: $APP_URL"
echo "Dashboard: $APP_URL/dashboard"
echo "Login: $APP_URL/auth/login"
echo ""
echo "Identifiants par défaut:"
echo "  Email: admin@example.com"
echo "  Mot de passe: admin123"
echo ""
echo -e "${YELLOW}⚠️  N'oubliez pas de changer le mot de passe !${NC}"
echo ""

