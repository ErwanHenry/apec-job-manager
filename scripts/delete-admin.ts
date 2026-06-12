import { PrismaClient } from '@prisma/client'

const prisma = new PrismaClient()

async function deleteAdminUser() {
  try {
    console.log('🗑️  Suppression de l\'utilisateur admin...')

    const deletedUser = await prisma.user.delete({
      where: { email: 'admin@example.com' },
    })

    console.log('✅ Utilisateur admin supprimé avec succès!')
    console.log('📧 Email:', deletedUser.email)
  } catch (error: any) {
    if (error.code === 'P2025') {
      console.log('ℹ️  L\'utilisateur admin n\'existe pas')
    } else {
      console.error('❌ Erreur lors de la suppression:', error)
      throw error
    }
  } finally {
    await prisma.$disconnect()
  }
}

deleteAdminUser()
  .then(() => {
    console.log('✅ Terminé!')
    process.exit(0)
  })
  .catch((error) => {
    console.error('❌ Erreur:', error)
    process.exit(1)
  })
