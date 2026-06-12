import { PrismaClient } from '@prisma/client'

const prisma = new PrismaClient()

async function createAdminUser() {
  try {
    console.log('🔄 Création de l\'utilisateur admin en production...')

    // Vérifier si l'utilisateur existe déjà
    const existingUser = await prisma.user.findUnique({
      where: { email: 'admin@example.com' },
    })

    if (existingUser) {
      console.log('ℹ️  L\'utilisateur admin existe déjà')
      console.log('📧 Email:', existingUser.email)
      console.log('👤 Nom:', existingUser.name)
      console.log('🔑 Rôle:', existingUser.role)
      return
    }

    // Créer l'utilisateur admin
    // Hash bcrypt pour "admin123": $2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYfQs9kKgU6
    const admin = await prisma.user.create({
      data: {
        email: 'admin@example.com',
        password: '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewY5GyYfQs9kKgU6',
        name: 'Admin',
        role: 'ADMIN',
        emailVerified: new Date(),
      },
    })

    console.log('✅ Utilisateur admin créé avec succès!')
    console.log('📧 Email:', admin.email)
    console.log('👤 Nom:', admin.name)
    console.log('🔑 Rôle:', admin.role)
    console.log('')
    console.log('🔐 Identifiants de connexion:')
    console.log('   Email: admin@example.com')
    console.log('   Mot de passe: admin123')
    console.log('')
    console.log('⚠️  IMPORTANT: Changez ce mot de passe après la première connexion!')
  } catch (error: any) {
    if (error.code === 'P2002') {
      console.log('ℹ️  L\'utilisateur admin existe déjà')
    } else {
      console.error('❌ Erreur lors de la création de l\'admin:', error)
      throw error
    }
  } finally {
    await prisma.$disconnect()
  }
}

createAdminUser()
  .then(() => {
    console.log('✅ Terminé!')
    process.exit(0)
  })
  .catch((error) => {
    console.error('❌ Erreur:', error)
    process.exit(1)
  })
