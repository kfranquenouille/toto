# Constitution du Template BEIT Cloud Run

## Principes Fondamentaux

### I. L'Infrastructure as Code (IaC) d'abord
Toute l'infrastructure est définie dans Terraform. Aucune modification manuelle dans la console Google Cloud n'est autorisée pour les environnements persistants. L'état Terraform (state) doit être stocké à distance (GCS) avec le verrouillage activé pour garantir la cohérence.

### II. Artefacts Immuables
Construire une seule fois, déployer partout. L'image Docker est la source unique de vérité.
- L'application est conteneurisée à l'aide de Docker.
- La configuration est injectée via des variables d'environnement ou Secret Manager, jamais intégrée dans l'image pour des environnements spécifiques.
- Le même digest d'image est promu des tests vers la production.

### III. CI/CD Automatisé
Les GitHub Actions régissent l'ensemble du cycle de vie.
- **Pull Requests :** Déclenchent le linting (Terraform/Code), les tests unitaires et un `terraform plan` pour prévisualiser les changements.
- **Branche Main :** Les fusions déclenchent la construction/poussée de l'image vers l'Artifact Registry et un `terraform apply` pour déployer sur Cloud Run.
- Aucun déploiement ne contourne le pipeline.

### IV. Sécurité et Moindre Privilège
La sécurité est conçue dès le départ, pas ajoutée après coup.
- Les rôles IAM sont limités aux permissions minimales absolues requises.
- Les comptes de service (Service Accounts) sont distincts par service/fonction.
- Les secrets ne sont **jamais** commis dans git. Ils sont gérés via Google Secret Manager ou les GitHub Secrets et injectés au moment de l'exécution.
- L'accès public est explicitement contrôlé (invocations Cloud Run authentifiées ou non).

### V. Simplicité et Réutilisabilité
En tant que projet template, la modularité est essentielle.
- Le code Terraform doit être modulaire et fortement paramétré.
- Les valeurs par défaut doivent permettre un déploiement "Hello World" immédiat.
- La documentation (README) est traitée comme un citoyen de première classe au même titre que le code.

## Standards de la Pile Technique

- **Fournisseur Cloud :** Google Cloud Platform (GCP)
- **Calcul :** Google Cloud Run (Serverless)
- **Infrastructure :** Terraform (Dernière version stable)
- **CI/CD :** GitHub Actions
- **Registre de Conteneurs :** Google Artifact Registry
- **Application :** "Hello World" Dockerisé (Stateless)

## Flux de Travail (Workflow)

1.  **Branche de Fonctionnalité (Feature Branch) :** Créer une branche pour les nouvelles fonctionnalités ou les changements d'infra.
2.  **Validation Locale :** Exécuter les tests locaux et `terraform validate`.
3.  **Pull Request :** Soumettre la PR ; le pipeline CI exécute le `plan` et les tests.
4.  **Revue :** Revue par les pairs obligatoire.
5.  **Fusion et Déploiement :** La fusion dans `main` déclenche le pipeline de déploiement en production.

**Version :** 1.0.0 | **Ratifiée :** 2026-01-20