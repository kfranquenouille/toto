# Beit Cloud Run Terraform Module Constitution

## Principes Fondamentaux

### I. Modularité et Réutilisabilité
Le module doit être conçu pour être intégré dans n'importe quelle infrastructure GCP sans dépendances circulaires. Chaque fonctionnalité optionnelle (ex: Custom Domain, VPC Connector) doit être activable via des variables booléennes. Les variables doivent avoir des descriptions claires et des types précis.

### II. Sécurité par Défaut (Least Privilege)
Le module doit appliquer le principe du moindre privilège. Par défaut, l'accès public (allUsers) doit être désactivé. Le module doit encourager l'utilisation d'identités de service (Service Accounts) dédiées plutôt que le compte par défaut. Les secrets doivent être gérés via Secret Manager.

### III. Validation et Qualité du Code
Tout changement doit passer par une validation statique (`terraform validate`), un linting (`tflint`) et une analyse de sécurité (`checkov` ou `tfsec`). Le code doit suivre les conventions de style officielles de Terraform (utilisation systématique de `terraform fmt`).

### IV. Documentation Automatisée
La documentation des variables, des sorties (outputs) et des ressources doit être maintenue à jour. L'utilisation de `terraform-docs` est obligatoire pour générer le contenu du README.md du module afin de garantir la synchronisation entre le code et sa documentation.

### V. Gestion des Versions et Stabilité
Le module doit suivre le versionnage sémantique (SemVer). Les changements cassants (breaking changes) doivent être documentés avec un guide de migration. Les versions des fournisseurs (providers) et de Terraform doivent être contraintes pour assurer la reproductibilité.

## Standards Techniques

### Stack Technologique
- **Terraform**: >= 1.0.0
- **Providers**: Google Cloud Provider (hashicorp/google)
- **Tests**: Terraform Test Framework (natif) ou Terratest

### Conventions de Nommage
Toutes les ressources créées par le module doivent suivre un schéma de nommage cohérent, incluant idéalement un préfixe de projet, l'environnement et le nom du service, pour éviter les collisions de noms dans GCP.

## Gouvernance
Cette constitution est le document de référence pour toutes les revues de code (PR). Toute dérogation aux principes ci-dessus doit être explicitement justifiée et documentée.

**Version**: 1.0.0 | **Ratifiée**: 24 Février 2026 | **Dernière modification**: 24 Février 2026
