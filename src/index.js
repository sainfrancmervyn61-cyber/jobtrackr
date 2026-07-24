const express = require('express');
const { PrismaClient } = require('@prisma/client');

const app = express();
const prisma = new PrismaClient();
const PORT = process.env.PORT || 3000;

app.use(express.json());

// Endpoint de test de santé
app.get('/api/health', (req, res) => {
  res.json({ status: 'OK', message: 'Backend JobTrackr opérationnel !' });
});

// Endpoint pour récupérer tous les statuts
app.get('/api/statuts', async (req, res) => {
  try {
    const statuts = await prisma.statut.findMany();
    res.json(statuts);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

app.listen(PORT, () => {
  console.log(`🚀 Serveur démarré sur http://localhost:${PORT}`);
});