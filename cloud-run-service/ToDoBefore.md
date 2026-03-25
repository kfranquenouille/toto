## Configuration acces GCP
Avant de commencer, il faut s'assurer que l'on soit connecter a GCP et configurer le projet par défaut afin d'eviter de le preciser à chaque commande shell.
```bash
gcloud auth login
gcloud config set project PROJECT-ID
```

## Configuration deploiement sur GCP
### Étape 1 : Activer l'API IAM Credentials
Assurez-vous que l'API nécessaire est activée sur votre projet
Ran terminal command: 
```bash
gcloud services enable iamcredentials.googleapis.com --project="PROJECT-ID"
```

### Étape 2 : Créer le Pool d'Identités
Cela va créer un "groupe" pour vos identités externes (comme GitHub Actions).
Ran terminal command:
```bash
gcloud iam workload-identity-pools create "github-pool" \
  --project="PROJECT-ID" \
  --location="global" \
  --display-name="GitHub Actions Pool"
```

### Étape 3 : Créer le Fournisseur d'Identités pour GitHub
Cela lie votre pool à votre dépôt GitHub spécifique.
Ran terminal command: 
```bash
gcloud iam workload-identity-pools providers create-oidc "github-provider" \
  --project="PROJECT-ID" \
  --location="global" \
  --workload-identity-pool="github-pool" \
  --display-name="GitHub Actions Provider" \
  --attribute-mapping="google.subject=assertion.sub,attribute.actor=assertion.actor,attribute.repository=assertion.repository" \
  --attribute-condition="attribute.repository == 'REPOSITORY-NAME'" \
  --issuer-uri="https://token.actions.githubusercontent.com"
```

### Étape 4 : Lier le Compte de Service GCP à l'Identité GitHub
Maintenant, il faut autoriser les actions GitHub de votre dépôt (`REPOSITORY-NAME`) à emprunter l'identité d'un compte de service GCP.

1.  **Quel est l'e-mail du compte de service** que vous voulez utiliser ? Vous pouvez en créer un nouveau ou utiliser un existant. Si vous n'en avez pas, vous pouvez en créer un comme ceci :

    ```bash
    gcloud iam service-accounts create terraform-deployer \
      --project="PROJECT-ID" \
      --display-name="Terraform Deployer"
    ```

2.  Une fois que vous avez l'e-mail du compte de service (ex: `terraform-deployer@PROJECT-ID.iam.gserviceaccount.com`), exécutez cette commande pour créer la liaison :

    ```bash
    gcloud iam service-accounts add-iam-policy-binding "terraform-deployer@PROJECT-ID.iam.gserviceaccount.com" \
      --project="PROJECT-ID" \
      --role="roles/iam.workloadIdentityUser" \
      --member="principalSet://iam.googleapis.com/projects/$(gcloud projects describe PROJECT-ID --format='value(projectNumber)')/locations/global/workloadIdentityPools/github-pool/attribute.repository/REPOSITORY-NAME"
    ```
    *(N'oubliez pas de remplacer l'e-mail du compte de service si le vôtre est différent).*

### Étape 5 : Obtenir la Valeur Finale
Maintenant que tout est configuré, vous pouvez enfin récupérer la valeur pour `GCP_WORKLOAD_IDENTITY_PROVIDER`.

1.  **Récupérez votre numéro de projet** :
Ran terminal command:
 
    ```bash
    gcloud projects describe PROJECT-ID --format="value(projectNumber)"
    ```

2.  **Assemblez la chaîne finale**. Avec le numéro de projet `XXXXXXXXXXX`, votre `POOL_ID` (`github-pool`) et votre `PROVIDER_ID` (`github-provider`), la valeur est :

    ```
    projects/XXXXXXXXXXX/locations/global/workloadIdentityPools/github-pool/providers/github-provider
    ```

C'est cette valeur que vous devez mettre dans le secret GitHub `GCP_WORKLOAD_IDENTITY_PROVIDER`. L'autre secret, `GCP_SERVICE_ACCOUNT`, sera l'adresse e-mail complète du compte de service que vous avez lié.

## (optionnel) Build manuel de l'image Docker
Dans un cadre de test, il est possible de creer l'image Docker et la push sur l'Artifact Registry.

```bash
cd cloud-run-service/apps/hello-world
gcloud auth configure-docker europe-west1-docker.pkg.dev
GCP_PROJECT_ID="PROJECT-ID"
GCP_REGION="europe-west1"
GAR_REPOSITORY="app-images"
IMAGE_NAME="hello-world-app"
IMAGE_TAG="latest"
FULL_IMAGE_URL="${GCP_REGION}-docker.pkg.dev/${GCP_PROJECT_ID}/${GAR_REPOSITORY}/${IMAGE_NAME}:${IMAGE_TAG}"
docker build -t $FULL_IMAGE_URL ./
docker push $FULL_IMAGE_URL
```

## :warning: **IMPORTANT** Deploiement du bucket GCP pour les states et d'un environnement
### Deploiement manuel et **A FAIRE EN PREMIER LIEU** 
Afin de stocker les etats (tfstates) des déploiements Terraform, un Bucket GCP est nécessaire. Il ne contient que l'état de l'environnement et non son état à lui (inute dans notre car 1 seule création est necessaire)

Dans le fichier ```terraform.tfvars``` :
project_id  :--> GCP project ID
region      :--> GCP region
bucket_name :--> Nom du bucket GCP

```bash
cd cloud-run-service/backend
terraform init
terraform plan
terraform apply -auto-approve -var-file=terraform.tfvars
```
### Deploiement d'un environnement

```bash
cd cloud-run-service/envs/dev
terraform init
terraform plan
terraform apply -auto-approve
```
## Validation du déploiement
Une fois le deploiement de l'environnement terminé, le SERVICE_URL est mis en output. Il s'agit de l'URL mise à disposition pour acceder à l'application

Par exemple : 

Outputs:
service_url = "https://hello-world-vs6hlp5woa-ew.a.run.app"

Par défaut, l'acces public est interdit avec la valeur allow_public_access. Il est possible de passer la valeur a TRUE et de tester directement l'url qui donnera un "Hello World"
Dans le cas où l'acces reste privé, voici une solution pour tester :
```bash
curl -H "Authorization: Bearer $(gcloud auth print-identity-token)" https://hello-world-vs6hlp5woa-ew.a.run.app
```

## Clean du projet
Allez dans le repertoire de l'environnement, et lancez la destruction manuelle
```bash
cd cloud-run-service/envs/dev
terraform init
terraform destroy
```

Vu que l'on ne garde pas l'etat du bucket GCP, il suffit de supprimer le bucket GCP directement sur le console GCP web