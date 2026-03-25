# Remplissez ici votre ID de projet GCP
project_id   = "optimal-chimera-480013-q2"
region       = "europe-west1"
service_name = "hello-world-test"
image_path   = "us-central1-docker.pkg.dev/optimal-chimera-480013-q2/app-images/hello-world-app:latest"
#image_path   = "gcr.io/cloudrun/hello"

# Option d'accès public
allow_public_access = false

# Limites de ressources
cpu_limit    = "1"
memory_limit = "768Mi"

# Variables d'environnement (Exemple)
# env_vars = {
#   NODE_ENV = "production"
#   LOG_LEVEL = "debug"
# }

#Secrets (Exemple)
# secrets = [
#   {
#     env_var     = "DB_PASSWORD"
#     secret_name = "my-db-password"
#     version     = "latest"
#   }
# ]

# Observabilité et Alerting
enable_observability = true
enable_alerting      = false
alert_email          = "kfranquenouille@gmail.com"
