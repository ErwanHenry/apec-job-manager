# 🚀 Configuration Vercel Storage - Guide Rapide

## Étape 1: Activer Vercel Postgres ✅

1. Ouvrez: https://vercel.com/erwan-henrys-projects/apec-job-manager/stores
2. Cliquez sur **Create Database** → **Postgres**
3. Sélectionnez le plan **Hobby** (gratuit)
4. Nom suggéré: `apec-job-manager-db`
5. Région: `Washington D.C. (iad1)` (même que votre app)
6. Cliquez **Create**

✅ Les variables seront automatiquement ajoutées:
- `POSTGRES_URL`
- `POSTGRES_PRISMA_URL`
- `POSTGRES_URL_NON_POOLING`
- `POSTGRES_USER`
- `POSTGRES_HOST`
- `POSTGRES_PASSWORD`
- `POSTGRES_DATABASE`

## Étape 2: Activer Vercel KV (Redis) ✅

1. Sur la même page **Stores**
2. Cliquez **Create Database** → **KV**
3. Sélectionnez le plan **Hobby** (gratuit)
4. Nom suggéré: `apec-job-manager-kv`
5. Région: `Washington D.C. (iad1)`
6. Cliquez **Create**

✅ Les variables seront automatiquement ajoutées:
- `KV_URL`
- `KV_REST_API_URL`
- `KV_REST_API_TOKEN`
- `KV_REST_API_READ_ONLY_TOKEN`

## Étape 3: Activer Vercel Blob ✅

1. Sur la même page **Stores**
2. Cliquez **Create Database** → **Blob**
3. Sélectionnez le plan **Hobby** (gratuit)
4. Nom suggéré: `apec-job-manager-blob`
5. Cliquez **Create**

✅ Les variables seront automatiquement ajoutées:
- `BLOB_READ_WRITE_TOKEN`

## Étape 4: Ajouter les variables supplémentaires ✅

Allez sur: https://vercel.com/erwan-henrys-projects/apec-job-manager/settings/environment-variables

Ajoutez ces variables (pour Production, Preview, Development):

```bash
# Authentication
NEXTAUTH_URL=https://apec-job-manager.vercel.app
NEXTAUTH_SECRET=<générer avec: openssl rand -base64 32>

# APEC Credentials
APEC_EMAIL=erwan.henry@spikeelabs.fr
APEC_PASSWORD=AbcWxcvbn1234*

# Cron Secret
CRON_SECRET=<générer avec: openssl rand -base64 32>
```

## Étape 5: Une fois terminé ✅

Revenez dans le terminal et dites-moi: **"J'ai créé les storage Vercel"**

Je pourrai alors:
1. ✅ Récupérer les variables d'environnement
2. ✅ Exécuter les migrations Prisma
3. ✅ Créer l'utilisateur admin
4. ✅ Redéployer l'application

---

⏱️ **Temps estimé**: 5 minutes
🔗 **Lien direct**: https://vercel.com/erwan-henrys-projects/apec-job-manager/stores
