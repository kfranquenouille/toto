# BE’IT – Cloud Run Template

Template standard pour déployer une application sur **Google Cloud Run** via **Terraform**, **GitHub Actions** et **Spec-Kit** (Cursor), dans une approche de **spec-driven development**.

Ce projet sert à la fois :
- de **template officiel BE’IT** pour de futurs projets Cloud Run,
- et de **parcours de montée en compétences** (Terraform, CI/CD, Cloud Run, IA avec Cursor, gestion de projet technique).

---

## 🎯 Objectifs globaux

1. Construire un **template réutilisable** pour déployer une application BE’IT sur Google Cloud Run.
2. Standardiser l’infrastructure avec **Terraform** (modules, environnements, backend remote).
3. Mettre en place un pipeline **CI/CD complet** avec GitHub Actions (build, test, déploiement Terraform).
4. Utiliser **Spec-Kit + Cursor** pour :
   - cadrer le projet (constitution, spec),
   - générer un plan et un backlog,
   - aider à l’implémentation et à la documentation.
5. Adopter une posture de **chef de projet technique** :
   - organisation du travail (issues, board, roadmap),
   - documentation structurée,
   - présentation finale du résultat.

---

## 🧱 Architecture cible

Le template devra fournir :

### 1. Infrastructure Terraform

- Un **module Terraform** réutilisable, par exemple `infra/modules/cloud_run_service/`, qui gère :
  - un **Service Cloud Run** (image container en entrée),
  - un **Service Account** dédié,
  - les **rôles IAM** minimaux nécessaires,
  - la configuration CPU, mémoire, concurrency, autoscaling,
  - les **variables d’environnement**,
  - l’intégration avec **Secret Manager** pour les secrets,
  - l’activation des **logs** et du **monitoring** standard.

- Trois environnements distincts (avec chacun son state / workspace) :
  - `dev`
  - `stage`
  - `prod`

- Un **backend Terraform** basé sur un bucket **GCS** pour stocker les états (`infra/bootstrap`).

---

### 2. Application de démonstration

Dossier `app/` :

- Une application simple (API ou web) écrite dans le langage de ton choix (Node, Python, Go, etc.).
- Un **Dockerfile optimisé Cloud Run** (entrypoint clair, port configuré).
- Des **tests basiques** (optionnels mais recommandés).

L’objectif est d’avoir un artefact concret à déployer via le pipeline.

---

### 3. CI/CD GitHub Actions

Dossier `.github/workflows/` :

- **Workflow CI** (ex : `ci-build.yml`) :
  - lint / tests basiques,
  - build de l’image Docker,
  - push dans **Artifact Registry** (GCP).

- **Workflow CD** (ex : `cd-terraform.yml`) :
  - `terraform fmt`,
  - `terraform validate`,
  - `terraform plan` (sur Pull Request),
  - `terraform apply` (sur branche `main` ou sur tag/release).

L’authentification à GCP sera gérée de manière sécurisée (OIDC ou secrets GitHub).

---

### 4. Documentation

Dossier `docs/` :

- `architecture.md` :
  - vue d’ensemble de l’architecture (infra + applicatif),
  - diagramme (même simple) des composants,
  - explication des modules Terraform et des environnements.

- `runbook.md` :
  - “Que faire si un déploiement échoue ?”
  - “Comment rollback ?”
  - “Comment diagnostiquer un problème Cloud Run ?”

- éventuellement d’autres docs :
  - `notes-design.md`,
  - `backlog.md` (si utile).

---

## 📂 Structure recommandée du repository

```bash
/
├── app/                         # Application de démonstration
│   ├── Dockerfile
│   └── src/...
├── infra/
│   ├── bootstrap/               # Backend Terraform (GCS, SA Terraform)
│   ├── modules/
│   │   └── cloud_run_service/   # Module Cloud Run réutilisable
│   └── envs/
│       ├── dev/
│       ├── stage/
│       └── prod/
├── .github/
│   └── workflows/               # Pipelines CI/CD
├── docs/
│   ├── architecture.md
│   └── runbook.md
├── .gitignore
└── README.md
