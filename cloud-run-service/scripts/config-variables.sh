#!/bin/bash

set -e

# Couleurs pour les messages
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Configuration de Google Cloud Workload Identity Federation ===${NC}"

# Demander les variables à l'utilisateur
read -p "Entrez votre ID de projet GCP (PROJECTID) : " PROJECTID
read -p "Entrez votre nom de dépôt GitHub (ex: owner/repo) : " REPOSITORY-NAME

if [ -z "$PROJECTID" ] || [ -z "$REPOSITORY-NAME" ]; then
    echo "Erreur : L'ID de projet et le nom du dépôt sont obligatoires."
    exit 1
else 
    export PROJECTID
    export REPOSITORY-NAME
fi