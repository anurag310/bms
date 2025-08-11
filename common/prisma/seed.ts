import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  const roles = [
    { name: 'Admin', description: 'Has full access to manage the system' },
    { name: 'Driver', description: 'Responsible for driving assigned buses' },
    { name: 'Passenger', description: 'Can browse, book, and manage trips' },
    { name: 'Support Staff', description: 'Handles customer queries and complaints' },
  ];

  for (const role of roles) {
    await prisma.role.upsert({
      where: { name: role.name },
      update: {}, // no update here — we just want to skip if exists
      create: role,
    });
  }

  console.log('Roles seeded successfully');
}

main()
  .catch((e) => {
    console.error('Seeding error:', e);
    process.exit(1);
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
