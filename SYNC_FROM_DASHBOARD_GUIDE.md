# 🚀 Guide: Synchroniser APEC depuis le Dashboard

## ✅ Implémentation Terminée!

Vous pouvez maintenant synchroniser les jobs APEC directement depuis votre dashboard web, sans utiliser curl ou l'API!

---

## 📍 Accès au Dashboard

**URL**: https://next-nwfq80lx9-erwan-henrys-projects.vercel.app/dashboard

**Identifiants**:
- Email: `admin@example.com`
- Password: `admin123`

---

## 🔄 Comment Synchroniser

### Étape 1: Se Connecter
1. Allez sur https://next-nwfq80lx9-erwan-henrys-projects.vercel.app/login
2. Entrez vos identifiants admin
3. Cliquez sur "Se connecter"

### Étape 2: Cliquer sur "Synchroniser APEC"
1. Vous êtes redirigé automatiquement vers `/dashboard`
2. En haut à droite, à côté du titre "Tableau de bord", vous verrez un bouton **"Synchroniser APEC"** avec une icône de flèches circulaires
3. Cliquez dessus

### Étape 3: Attendre la Synchronisation
- Le bouton affiche: **"Synchronisation en cours... Xs"** (avec le temps écoulé)
- La synchronisation peut prendre entre **10 et 40 secondes**
- Vous verrez le compteur de temps en temps réel

### Étape 4: Voir les Résultats
Une fois terminée, vous verrez un encadré vert avec:
- **Créées**: Nombre de nouvelles annonces
- **Mises à jour**: Nombre d'annonces modifiées
- **Inchangées**: Nombre d'annonces identiques
- **Erreurs**: Nombre d'erreurs éventuelles

Le dashboard se **rafraîchit automatiquement** pour afficher les nouvelles données!

---

## 📊 Fonctionnalités

### 1. Feedback en Temps Réel
- Compteur de temps (1s, 2s, 3s... jusqu'à 40s max)
- Indication visuelle pendant le chargement
- Message d'information sur la durée estimée

### 2. Gestion des Erreurs
Si la synchronisation échoue, vous verrez un encadré rouge avec:
- Le message d'erreur détaillé
- Un conseil pour vérifier vos credentials APEC

**Erreurs courantes**:
- `APEC_EMAIL and APEC_PASSWORD environment variables are required` → Variables manquantes sur Vercel
- `Authentication failed` → Credentials APEC incorrects
- `Browser initialization failed` → Problème avec Playwright (normalement résolu avec cette version)

### 3. Historique de Synchronisation
En dessous sur le dashboard, vous verrez l'**Historique de synchronisation** qui se met à jour automatiquement avec:
- Type de sync (full/incremental)
- Statut (success/error/pending)
- Statistiques détaillées
- Durée de la synchronisation

---

## 🔧 Technologie Utilisée

### Frontend
- **React Client Component** (`'use client'`)
- **Next.js App Router** (route `/dashboard`)
- **Tailwind CSS** pour le styling
- **Heroicons** pour les icônes

### Backend
- **Playwright** + **playwright-aws-lambda** (remplace Puppeteer)
  - Plus moderne et stable
  - Meilleure gestion des binaires sur Vercel
  - API plus claire et intuitive
- **Vercel Serverless Functions** (60s timeout)
- **Vercel KV (Redis)** pour le cache des cookies APEC
- **Encryption AES-256** pour sécuriser les cookies

### Architecture
```
Dashboard (Client Component)
    ↓
SyncButton (fetch /api/jobs/sync)
    ↓
API Route /api/jobs/sync (Server)
    ↓
ApecSyncService
    ↓
ApecServicePlaywright
    ↓
Playwright + Chromium (Vercel Serverless)
    ↓
APEC Website (https://entreprise.apec.fr)
    ↓
Prisma Accelerate Database
```

---

## 🐛 Debugging

### Voir les Logs Vercel
```bash
vercel logs next-c0woypbst-erwan-henrys-projects.vercel.app
```

### Vérifier les Variables d'Environnement
```bash
vercel env ls
```

**Variables requises**:
- ✅ `APEC_EMAIL` - Votre email APEC entreprise
- ✅ `APEC_PASSWORD` - Votre mot de passe APEC
- ✅ `ENCRYPTION_KEY` - Clé de chiffrement 64 caractères hex
- ✅ `KV_URL`, `KV_REST_API_URL`, etc. - Vercel KV (Redis)

### Si la Sync Échoue

**1. Vérifier les credentials APEC**:
- Connectez-vous manuellement sur https://entreprise.apec.fr
- Vérifiez que vos identifiants fonctionnent
- Si changement de mot de passe, mettez à jour `APEC_PASSWORD` sur Vercel

**2. Vérifier l'ENCRYPTION_KEY**:
```bash
# Générer une nouvelle clé
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"

# Ajouter sur Vercel
vercel env add ENCRYPTION_KEY production
```

**3. Redéployer après changement d'env**:
```bash
vercel --prod --yes
```

---

## 📝 Améliorations Futures Possibles

- [ ] **Synchronisation automatique** (Cron job Vercel - toutes les 6h)
- [ ] **Barre de progression** détaillée (initialisation, auth, scraping)
- [ ] **Notifications push** quand la sync est terminée
- [ ] **Historique étendu** avec filtres par date/statut
- [ ] **Sync incrémentale** (seulement les changements)
- [ ] **Multi-comptes APEC** (pour gérer plusieurs comptes entreprise)

---

## 🎯 Avantages vs cURL

| Critère | cURL/API | Dashboard |
|---------|----------|-----------|
| **Facilité** | ❌ Commande technique | ✅ Un clic |
| **Feedback** | ❌ JSON brut | ✅ Interface visuelle |
| **Temps réel** | ❌ Attente silencieuse | ✅ Compteur live |
| **Erreurs** | ❌ Messages cryptiques | ✅ Explications claires |
| **Historique** | ❌ Logs Vercel | ✅ Interface intégrée |
| **Accessibilité** | ❌ Terminal requis | ✅ N'importe quel navigateur |

---

## 📄 Fichiers Importants

**Nouveaux Fichiers**:
- `components/dashboard/SyncButton.tsx` - Bouton de synchronisation React
- `lib/services/apecServicePlaywright.ts` - Service Playwright serverless

**Fichiers Modifiés**:
- `app/(dashboard)/dashboard/page.tsx` - Intégration du bouton
- `lib/services/apecSyncService.ts` - Utilise le nouveau service Playwright
- `package.json` - Playwright au lieu de Puppeteer

**Documentation**:
- `APEC_SYNC_GUIDE.md` - Configuration complète APEC
- `DEPLOYMENT_SUCCESS.md` - Guide de déploiement
- `SYNC_FROM_DASHBOARD_GUIDE.md` - Ce guide ⭐

---

**Date**: 2025-10-25
**Version**: 2.0 (Playwright + Dashboard UI)
**Status**: ✅ Production Ready
