-- CreateTable
CREATE TABLE "Entreprise" (
    "id_entreprise" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "nom_entreprise" TEXT NOT NULL,
    "contact_nom" TEXT,
    "contact_email" TEXT
);

-- CreateTable
CREATE TABLE "Statut" (
    "id_statut" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "libelle_statut" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "Candidature" (
    "id_candidature" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "titre_poste" TEXT NOT NULL,
    "date_postulation" DATETIME DEFAULT CURRENT_TIMESTAMP,
    "lien_offre" TEXT,
    "notes_entretien" TEXT,
    "id_entreprise" INTEGER NOT NULL,
    "id_statut" INTEGER NOT NULL,
    CONSTRAINT "Candidature_id_entreprise_fkey" FOREIGN KEY ("id_entreprise") REFERENCES "Entreprise" ("id_entreprise") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "Candidature_id_statut_fkey" FOREIGN KEY ("id_statut") REFERENCES "Statut" ("id_statut") ON DELETE RESTRICT ON UPDATE CASCADE
);
