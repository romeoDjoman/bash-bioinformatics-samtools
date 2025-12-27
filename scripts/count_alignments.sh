#!/usr/bin/env bash

# Activer le mode strict pour éviter les erreurs silencieuses
set -euo pipefail

# Dossier contenant les fichiers BAM
DATA_DIR="../data"

echo "Counting alignments in BAM files"
echo "--------------------------------"

# Boucle sur tous les fichiers BAM
for file in ${DATA_DIR}/sample_*.bam; do

    # Vérifie que le fichier existe et n'est pas vide
    if [[ -s "$file" ]]; then

        # Compte le nombre d'alignements avec samtools
        alignments=$(samtools view -c "$file")

        # Affiche le nom du fichier et le nombre d'alignements
        echo "$(basename "$file") : $alignments alignments"

    else
        # Message d'erreur si le fichier est manquant ou vide
        echo "WARNING: $(basename "$file") is empty or missing"
    fi

done
