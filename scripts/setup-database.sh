#!/bin/bash

echo "🚀 Configuration de la base de données APEC Job Manager"
echo ""

# Couleurs pour l'affichage
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Étape 1: Récupérer les variables d'environnement de Vercel
echo -e "${BLUE}Étape 1: Récupération des variables d'environnement...${NC}"
vercel env pull .env.local

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Variables d'environnement récupérées${NC}"
else
    echo -e "${YELLOW}⚠️  Erreur lors de la récupération des variables${NC}"
    exit 1
fi

# Étape 2: Générer le client Prisma
echo ""
echo -e "${BLUE}Étape 2: Génération du client Prisma...${NC}"
npx prisma generate

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Client Prisma généré${NC}"
else
    echo -e "${YELLOW}⚠️  Erreur lors de la génération du client${NC}"
    exit 1
fi

# Étape 3: Exécuter les migrations
echo ""
echo -e "${BLUE}Étape 3: Exécution des migrations...${NC}"
npx prisma db push

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Migrations exécutées avec succès${NC}"
else
    echo -e "${YELLOW}⚠️  Erreur lors des migrations${NC}"
    exit 1
fi

# Étape 4: Créer l'utilisateur admin
echo ""
echo -e "${BLUE}Étape 4: Création de l'utilisateur admin...${NC}"

# Générer le hash du mot de passe "admin123"
ADMIN_PASSWORD_HASH='$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYfQs9kKgU6'

# Créer l'utilisateur via une requête SQL Prisma
node << 'NODESCRIPT'
const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function createAdmin() {
  try {
    const admin = await prisma.user.create({
      data: {
        email: 'admin@example.com',
        password: '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYfQs9kKgU6',
        name: 'Admin',
        role: 'ADMIN',
        emailVerified: new Date()
      }
    });
    
    console.log('✅ Utilisateur admin créé:', admin.email);
    process.exit(0);
  } catch (error) {
    if (error.code === 'P2002') {
      console.log('ℹ️  L\'utilisateur admin existe déjà');
      process.exit(0);
    }
    console.error('❌ Erreur:', error.message);
    process.exit(1);
  }
}

createAdmin();
NODESCRIPT

if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Utilisateur admin configuré${NC}"
else
    echo -e "${YELLOW}⚠️  Erreur lors de la création de l'admin${NC}"
fi

# Résumé final
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}✅ Configuration terminée !${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Informations de connexion:"
echo "  Email: admin@example.com"
echo "  Mot de passe: admin123"
echo ""
echo -e "${YELLOW}⚠️  IMPORTANT: Changez ce mot de passe après la première connexion !${NC}"
echo ""
echo "Prochaine étape: Redéployer sur Vercel"
echo "  Commande: vercel --prod"
echo ""

