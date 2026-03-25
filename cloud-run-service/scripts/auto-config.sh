#!/bin/bash

set -e

# Couleurs pour les messages
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Configuration de Google Cloud Workload Identity Federation ===${NC}"

# Demander les variables à l'utilisateur
read -p "Entrez votre ID de projet GCP (PROJECT_ID) : " PROJECT_ID
read -p "Entrez votre nom de dépôt GitHub (ex: owner/repo) : " REPOSITORY_NAME

if [ -z "$PROJECT_ID" ] || [ -z "$REPOSITORY_NAME" ]; then
    echo "Erreur : L'ID de projet et le nom du dépôt sont obligatoires."
    exit 1
fi

echo -e "\n${BLUE}1. Connexion et configuration du projet...${NC}"
gcloud auth login
gcloud config set project "$PROJECT_ID"

echo -e "\n${BLUE}2. Activation de l'API IAM Credentials...${NC}"
gcloud services enable iamcredentials.googleapis.com --project="$PROJECT_ID"

echo -e "\n${BLUE}3. Création du Workload Identity Pool...${NC}"
# On ignore l'erreur si le pool existe déjà
gcloud iam workload-identity-pools create "github-pool" \
    --project="$PROJECT_ID" \
    --location="global" \
    --display-name="GitHub Actions Pool" || echo "Le pool existe peut-être déjà, on continue..."

echo -e "\n${BLUE}4. Création du Workload Identity Provider...${NC}"
gcloud iam workload-identity-pools providers create-oidc "github-provider" \
    --project="$PROJECT_ID" \
    --location="global" \
    --workload-identity-pool="github-pool" \
    --display-name="GitHub Actions Provider" \
    --attribute-mapping="google.subject=assertion.sub,attribute.actor=assertion.actor,attribute.repository=assertion.repository" \
    --attribute-condition="attribute.repository == '$REPOSITORY_NAME'" \
    --issuer-uri="https://token.actions.githubusercontent.com" || echo "Le provider existe peut-être déjà, on continue..."

echo -e "\n${BLUE}5. Création du Compte de Service...${NC}"
gcloud iam service-accounts create terraform-deployer \
    --project="$PROJECT_ID" \
    --display-name="Terraform Deployer" || echo "Le compte de service existe peut-être déjà, on continue..."

echo -e "\n${BLUE}6. Liaison IAM entre GitHub et le Compte de Service...${NC}"
PROJECT_NUMBER=$(gcloud projects describe "$PROJECT_ID" --format="value(projectNumber)")

gcloud iam service-accounts add-iam-policy-binding "terraform-deployer@$PROJECT_ID.iam.gserviceaccount.com" \
    --project="$PROJECT_ID" \
    --role="roles/iam.workloadIdentityUser" \
    --member="principalSet://iam.googleapis.com/projects/$PROJECT_NUMBER/locations/global/workloadIdentityPools/github-pool/attribute.repository/$REPOSITORY_NAME"

echo -e "\n${GREEN}=== CONFIGURATION TERMINÉE ===${NC}"
echo -e "Voici les valeurs à ajouter dans vos secrets GitHub :\n"

echo -e "${BLUE}GCP_WIF_PROVIDER_NAME :${NC}"
echo "projects/$PROJECT_NUMBER/locations/global/workloadIdentityPools/github-pool/providers/github-provider"

echo -e "\n${BLUE}GCP_SERVICE_ACCOUNT_EMAIL :${NC}"
echo "terraform-deployer@$PROJECT_ID.iam.gserviceaccount.com"

echo -e "\n${BLUE}GCP_PROJECT_ID :${NC}"
echo "$PROJECT_ID"
