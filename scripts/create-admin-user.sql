-- Script SQL pour créer l'utilisateur admin
-- À exécuter dans Vercel Postgres SQL Editor si nécessaire

-- Vérifier si l'utilisateur existe déjà
SELECT id, email, name, role FROM users WHERE email = 'admin@example.com';

-- Si l'utilisateur n'existe pas, le créer
-- Mot de passe: admin123 (hash bcrypt)
INSERT INTO users (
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
  SELECT 1 FROM users WHERE email = 'admin@example.com'
);

-- Vérifier la création
SELECT id, email, name, role, "emailVerified", "createdAt" 
FROM users 
WHERE email = 'admin@example.com';
