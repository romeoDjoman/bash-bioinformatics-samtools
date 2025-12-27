# Bash Bioinformatique – Analyse de fichiers BAM avec Samtools

## 📖 Description

Ce repository contient un **script Bash** conçu pour analyser des données d'alignement génomique stockées dans des fichiers **BAM** à l'aide de **samtools**, un outil standard en bioinformatique.

Le script parcourt automatiquement plusieurs fichiers BAM et affiche le nombre d'alignements contenus dans chacun d'eux.  
Il démontre l'application des **bonnes pratiques en Bash** sur des données biologiques réelles.

---

## 🧬 Contexte

Les données utilisées dans cet exercice proviennent d’un sous-ensemble du **projet 1000 Genomes**, l’un des plus grands ensembles de données génomiques publiques.

L’objectif n’est pas d’interpréter biologiquement les données, mais plutôt de :
- automatiser l’analyse en ligne de commande,
- traiter de manière sécurisée des fichiers binaires,
- appliquer les bonnes pratiques en scripting Bash.

---

## 🛠 Outils et technologies

- Bash (scripting sous Linux)
- Samtools
- Format de fichier BAM
- Ligne de commande Linux
- Conda (optionnel)

---

## ✨ Fonctionnalités

- Parcourt plusieurs fichiers BAM à l’aide de caractères génériques (wildcards)
- Vérifie l’existence et la validité des fichiers avant traitement
- Utilise `samtools view -c` pour compter les alignements
- Affichage clair et lisible pour l’utilisateur
- Exécution robuste avec paramètres stricts en Bash

---

## 📁 Structure du projet

```text
bash-bioinformatics-samtools/
│
├── data/
│   ├── sample_10000_11000.bam
│   ├── sample_11000_12000.bam
│   └── sample_12000_13000.bam
│
├── scripts/
│   └── count_alignments.sh
│
├── README.md
└── .gitignore
```

### ▶️ Utilisation
Prérequis

- Linux ou macOS
- samtools installé et accessible depuis le PATH

Exécution du script
cd scripts
bash count_alignments.sh

### 📊 Exemple de sortie
- sample_10000_11000.bam : 1947 alignements
- sample_11000_12000.bam : 2031 alignements
- sample_12000_13000.bam : 1896 alignements
