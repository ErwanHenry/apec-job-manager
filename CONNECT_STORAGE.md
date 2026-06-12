# 🔗 Connexion des Storage au projet APEC Job Manager

## Problème détecté

Vous avez créé les storage Vercel (Postgres, KV, Blob), mais ils ne sont **pas connectés** au projet `apec-job-manager`.

Résultat de `vercel env ls`: **No Environment Variables found**

## Solution : Connecter les Storage au projet

### Étape 1 : Ouvrir la page Storage du projet

🔗 **URL directe**: https://vercel.com/erwan-henrys-projects/apec-job-manager/stores

### Étape 2 : Connecter Postgres

1. Sur la page **Stores**, vous devriez voir votre base Postgres créée
2. Si elle n'est **pas listée** sous le projet, cliquez sur **"Connect Store"**
3. Sélectionnez **Postgres**
4. Choisissez la base que vous avez créée (probablement nommée `apec-job-manager-db`)
5. Cliquez **Connect**

✅ Les variables suivantes seront automatiquement ajoutées:
```
POSTGRES_URL
POSTGRES_PRISMA_URL
POSTGRES_URL_NON_POOLING
POSTGRES_USER
POSTGRES_HOST
POSTGRES_PASSWORD
POSTGRES_DATABASE
```

### Étape 3 : Connecter KV (Redis)

1. Toujours sur la page **Stores**
2. Cliquez sur **"Connect Store"** → **KV**
3. Choisissez votre store KV créé (probablement `apec-job-manager-kv`)
4. Cliquez **Connect**

✅ Les variables suivantes seront automatiquement ajoutées:
```
KV_URL
KV_REST_API_URL
KV_REST_API_TOKEN
KV_REST_API_READ_ONLY_TOKEN
```

### Étape 4 : Connecter Blob

1. Toujours sur la page **Stores**
2. Cliquez sur **"Connect Store"** → **Blob**
3. Choisissez votre store Blob créé (probablement `apec-job-manager-blob`)
4. Cliquez **Connect**

✅ La variable suivante sera automatiquement ajoutée:
```
BLOB_READ_WRITE_TOKEN
```

### Étape 5 : Ajouter les variables supplémentaires

🔗 **URL**: https://vercel.com/erwan-henrys-projects/apec-job-manager/settings/environment-variables

Ajoutez manuellement ces variables (cochez **Production**, **Preview**, **Development**):

1. **NEXTAUTH_URL**
   - Value: `https://apec-job-manager.vercel.app`

2. **NEXTAUTH_SECRET**
   - Générez avec: `openssl rand -base64 32`
   - Ou utilisez: `uRJ4K8vX9mP2nQ5tW7yZ1aB3cD6eF0gH4iJ8kL9mN2oP5qR7sT0uV3wX6yZ9aB2c`

3. **APEC_EMAIL**
   - Value: `erwan.henry@spikeelabs.fr`

4. **APEC_PASSWORD**
   - Value: `AbcWxcvbn1234*`

5. **CRON_SECRET**
   - Générez avec: `openssl rand -base64 32`
   - Ou utilisez: `cR9oN5sE2cR7eT4kL8mN1pQ6tU3vW9xY2zA5bC8dE1fG4hI7jK0lM3nO6pQ9rS2t`

## Vérification

Une fois que vous avez connecté tous les storage, exécutez:

```bash
vercel env ls
```

Vous devriez voir environ **15-20 variables** listées.

Ensuite, récupérez-les localement:

```bash
vercel env pull .env.local --yes
```

## Prochaine étape

Une fois les variables récupérées, revenez me dire: **"Les storage sont connectés"**

Je pourrai alors:
1. ✅ Exécuter les migrations Prisma
2. ✅ Créer l'utilisateur admin
3. ✅ Redéployer l'application
4. ✅ Vérifier que tout fonctionne

---

⏱️ **Temps estimé**: 3-5 minutes
🔗 **Lien direct**: https://vercel.com/erwan-henrys-projects/apec-job-manager/stores
