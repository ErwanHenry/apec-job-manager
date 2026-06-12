# 🔐 Créer l'utilisateur Admin dans Vercel Postgres

## Étape 1: Ouvrir l'interface SQL de Vercel Postgres

🔗 **Lien direct**: https://vercel.com/erwan-henrys-projects/next-app/stores

1. Cliquez sur votre base de données **Postgres**
2. Allez dans l'onglet **"Query"** ou **"Data"**

## Étape 2: Exécuter le SQL suivant

Copiez-collez ce code SQL et exécutez-le:

```sql
-- Créer l'utilisateur admin
INSERT INTO "User" (
  id,
  email,
  password,
  name,
  role,
  "emailVerified",
  "createdAt",
  "updatedAt"
)
SELECT
  gen_random_uuid(),
  'admin@example.com',
  '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYfQs9kKgU6',
  'Admin',
  'ADMIN',
  NOW(),
  NOW(),
  NOW()
WHERE NOT EXISTS (
  SELECT 1 FROM "User" WHERE email = 'admin@example.com'
);
```

## Étape 3: Vérifier la création

Exécutez cette requête pour vérifier:

```sql
SELECT id, email, name, role, "emailVerified", "createdAt"
FROM "User"
WHERE email = 'admin@example.com';
```

Vous devriez voir:
- **email**: admin@example.com
- **name**: Admin
- **role**: ADMIN

## Étape 4: Tester la connexion

Une fois l'utilisateur créé, allez sur:

🔗 **https://next-am8abb6g6-erwan-henrys-projects.vercel.app/login**

Identifiants:
- **Email**: `admin@example.com`
- **Mot de passe**: `admin123`

⚠️ **IMPORTANT**: Changez le mot de passe après votre première connexion!

---

## Alternative: Via l'interface Vercel

Si l'onglet Query n'est pas disponible:

1. Allez dans **Stores** → Votre base Postgres
2. Cherchez **"Browse"** ou **"Data"**
3. Cliquez sur la table **"User"**
4. Cliquez **"Insert Row"** ou **"Add Record"**
5. Remplissez:
   - **email**: admin@example.com
   - **password**: $2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYfQs9kKgU6
   - **name**: Admin
   - **role**: ADMIN
   - **emailVerified**: (date actuelle)
   - **createdAt**: (date actuelle)
   - **updatedAt**: (date actuelle)

---

## 🎯 Prochaines étapes

Une fois connecté:
1. Changez le mot de passe
2. Testez le scraping APEC
3. Explorez le dashboard
