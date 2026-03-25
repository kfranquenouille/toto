## Utilisation du projet 

Il est possible de **cloner** (méthode à privilégier) ou **non** le projet. 

1. Dans le cas ou l'on souhaite **cloner** le repo, on peut utiliser tout simplement utiliser les scripts mis a disposition et modifier le code puis faire des **pulls request** pour pousser sur les différents environnements

2. Dans le cas où l'on ne souhaite **pas cloner**, il est possible de creer une branche temporaire, de modifier le code et faire directement une Pull Request. 
Pour utiliser les scripts, il faut les copier et les mettre sur son poste

## Configuration des variables

Avant de commencer l'utilisation du module, il est préférable de définir des variables de configuration afin de configurer le repo gihub avec GCP.
Pour se faire, 2 choix peuvent être possible : 
 - version variables uniquement et jouer le restant de la documentation
 - version automatique et reprendre à l'utilisation du module cloud-run

Pour trouver les 2 méthodes, voici de qu'il en est : 

1. Version variables uniquement
cloud-run-service/scripts/config-variables.sh

2. Version full automatique
cloud-run-service/scripts/auto-config.sh

## Configuration acces GCP

Avant de commencer, il faut s'assurer que l'on soit connecter a GCP et configurer le projet par défaut afin d'eviter de le preciser à chaque commande shell.

```bash
gcloud auth login
gcloud config set project $PROJECTID
```

## Configuration deploiement sur GCP

### Étape 1 : Activer l'API IAM Credentials

Assurez-vous que l'API nécessaire est activée sur votre projet

Ran terminal command:
```bash
gcloud services enable iamcredentials.googleapis.com --project="$PROJECTID"
```

### Étape 2 : Créer le Pool d'Identités

Cela va créer un "groupe" pour vos identités externes (comme GitHub Actions).

Ran terminal command:
```bash
gcloud iam workload-identity-pools create "github-pool" \
--project="$PROJECTID" \
--location="global" \
--display-name="GitHub Actions Pool"
```

  

### Étape 3 : Créer le Fournisseur d'Identités pour GitHub

Cela lie votre pool à votre dépôt GitHub spécifique.

Ran terminal command:
```bash
gcloud iam  workload-identity-pools providers create-oidc "github-provider" \
--project="$PROJECTID" \
--location="global" \
--workload-identity-pool="github-pool" \
--display-name="GitHub Actions Provider" \
--attribute-mapping="google.subject=assertion.sub,attribute.actor=assertion.actor,attribute.repository=assertion.repository" \
--attribute-condition="attribute.repository == '$REPOSITORY-NAME'" \
--issuer-uri="https://token.actions.githubusercontent.com"
```

### Étape 4 : Lier le Compte de Service GCP à l'Identité GitHub

Maintenant, il faut autoriser les actions GitHub de votre dépôt (`$REPOSITORY-NAME`) à emprunter l'identité d'un compte de service GCP.

  1.  **Quel est l'e-mail du compte de service** que vous voulez utiliser ? Vous pouvez en créer un nouveau ou utiliser un existant. Si vous n'en avez pas, vous pouvez en créer un comme ceci :

```bash
gcloud iam service-accounts create terraform-deployer \
--project="$PROJECTID" \
--display-name="Terraform Deployer"
```

2. Une fois que vous avez l'e-mail du compte de service (ex: `terraform-deployer@$PROJECTID.iam.gserviceaccount.com`), exécutez cette commande pour créer la liaison :

```bash
gcloud iam service-accounts add-iam-policy-binding "terraform-deployer@$PROJECTID.iam.gserviceaccount.com" \
--project="$PROJECTID" \
--role="roles/iam.workloadIdentityUser" \
--member="principalSet://iam.googleapis.com/projects/$(gcloud projects describe $PROJECTID --format='value(projectNumber)')/locations/global/workloadIdentityPools/github-pool/attribute.repository/$REPOSITORY-NAME"
```
*(N'oubliez pas de remplacer l'e-mail du compte de service si le vôtre est différent).*

### Étape 5 : Obtenir la Valeur Finale

Maintenant que tout est configuré, vous pouvez enfin récupérer la valeur pour `GCP_WIF_PROVIDER_NAME`.

1.  **Récupérez votre numéro de projet** :

Ran terminal command:
```bash
gcloud projects describe $PROJECTID --format="value(projectNumber)"
```

2.  **Assemblez la chaîne finale**. Avec le numéro de projet `XXXXXXXXXXX`, votre `POOL_ID` (`github-pool`) et votre `PROVIDER_ID` (`github-provider`), la valeur est :

```
projects/XXXXXXXXXXX/locations/global/workloadIdentityPools/github-pool/providers/github-provider
```

C'est cette valeur que vous devez mettre dans le secret GitHub `GCP_WIF_PROVIDER_NAME`. L'autre secret, `GCP_SERVICE_ACCOUNT_EMAIL`, sera l'adresse e-mail complète du compte de service que vous avez lié.


## Utilisation du module Cloud-Run 

### Déploiement d'un environnement 
1. **Environnements disponibles**
	- dev 			---> branche GitHub **dev**
	- staging		---> branche GitHub **staging**
	- prod			---> branche GitHub **main**

2. **Paramètres du bucket GCP**

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_bucket_name"></a> [bucket\_name](#input\_bucket\_name) | The name of the GCS bucket. If empty, defaults to <project\_id>-tfstate. | `string` | `""` | no |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | The GCP project ID where the tfstate bucket will be created. | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | The GCP region for the tfstate bucket. | `string` | `"europe-west1"` | no |

3. **Paramètres des environnements**

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_alert_email"></a> [alert\_email](#input\_alert\_email) | The email address to send health alerts to. | `string` | `null` | no |
| <a name="input_allow_public_access"></a> [allow\_public\_access](#input\_allow\_public\_access) | Whether to allow public access. | `bool` | `false` | no |
| <a name="input_container_port"></a> [container\_port](#input\_container\_port) | The port the container listens on. | `number` | `8080` | no |
| <a name="input_cpu_limit"></a> [cpu\_limit](#input\_cpu\_limit) | The CPU limit for the container (e.g., '1', '2'). | `string` | `"1"` | no |
| <a name="input_enable_alerting"></a> [enable\_alerting](#input\_enable\_alerting) | If true, enables email alerts for service health. | `bool` | `false` | no |
| <a name="input_enable_observability"></a> [enable\_observability](#input\_enable\_observability) | If true, enables uptime checks and enhanced monitoring. | `bool` | `false` | no |
| <a name="input_env_vars"></a> [env\_vars](#input\_env\_vars) | A map of environment variables to pass to the container. | `map(string)` | `{}` | no |
| <a name="input_image_path"></a> [image\_path](#input\_image\_path) | The Docker image path. | `string` | `"gcr.io/cloudrun/hello"` | no |
| <a name="input_memory_limit"></a> [memory\_limit](#input\_memory\_limit) | The memory limit for the container (e.g., '512Mi', '1Gi'). | `string` | `"512Mi"` | no |
| <a name="input_project_id"></a> [project\_id](#input\_project\_id) | The GCP project ID. | `string` | n/a | yes |
| <a name="input_region"></a> [region](#input\_region) | The GCP region. | `string` | `"europe-west1"` | no |
| <a name="input_secrets"></a> [secrets](#input\_secrets) | A list of secrets to map to environment variables. | <pre>list(object({<br/> env_var = string<br/> secret_name = string<br/> version = string<br/> }))</pre> | `[]` | no |
| <a name="input_service_name"></a> [service\_name](#input\_service\_name) | The name of the test service. | `string` | `"hello-cloud-run-prod"` | no |
| <a name="input_vpc_connector_id"></a> [vpc\_connector\_id](#input\_vpc\_connector\_id) | The full ID of the VPC Access connector. | `string` | `null` | no |


4. **Build et déploiement d'une image Docker custom**
Pour cela, il suffit de déposer le dossier de l'application dans le répertoire ```cloud-run-service/apps/```
Sur GitHub, il faut renseigner des **secrets** et **variables d'environnement**

| Secrets | Variables |
|--|--|
|`GCP_PROJECT_ID`  | `ARTIFACT_REGISTRY_REPO` |
|`GCP_SERVICE_ACCOUNT_EMAIL`  | `GCP_REGION` |
|`GCP_WIF_PROVIDER_NAME` | `IMAGE_NAME` |

Le build et l'envoi sur l'Artifact Registry se fait automatiquement avec la CI/CD. Il suffit de remplir la valeur **image_path** dans le terraform de l'environnement en question



5. **Déploiement d'une image Docker existante**

Il suffit de remplir la valeur **image_path** dans le terraform de l'environnement en question. Exemple : 
```image_path = "gcr.io/cloudrun/hello"```

6. **Comment déployer ?**
	1. Création d'un PR vers la branche **dev**
	2. Avant de merge, lorsque la PR est crée, un terrafom plan va etre fait pour montrer ce qui va être appliqué
	Par défaut, le bucket GCP gérant les **tfstates**, est automatiquement crée si ce dernier n'existe pas et est nommé **beit-cloudrun-tfstate**
	3. Une fois les check OK, on peut merge la branche sur **dev**. L'environnement sera crée sur GCP
	4. Pour déployer sur les environnements suivants, il faut respecter le schéma suivant :
	**dev ---> staging ---> main**


## Validation du déploiement

Une fois le deploiement de l'environnement terminé, le SERVICE_URL est mis en output. Il s'agit de l'URL mise à disposition pour acceder à l'application

Par exemple :

Outputs:

service_url = "https://hello-world-vs6hlp5woa-ew.a.run.app"

Par défaut, l'acces public est interdit avec la valeur allow_public_access. Il est possible de passer la valeur a TRUE et de tester directement l'url qui donnera un "Hello World"

Dans le cas où l'acces reste privé, voici une solution pour tester :

```bash
curl -H  "Authorization: Bearer $(gcloud auth print-identity-token)"  https://hello-world-vs6hlp5woa-ew.a.run.app
```

## Clean du projet

Allez dans le repertoire de l'environnement, et lancez la destruction manuelle

```bash
cd cloud-run-service/envs/dev
terraform init
terraform destroy
```

Vu que l'on ne garde pas l'etat du bucket GCP, il suffit de supprimer le bucket GCP directement sur le console GCP web
