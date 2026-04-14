# Sécurité des Systèmes d'Information et Cloud Computing

> **Master 1 MASSI** — Laboratoires pratiques  
> Par **Ing. Abousidikou ODJO**

## Démarrage rapide

### Option 1 : GitHub Codespaces (recommandé)
1. Cliquez sur **Code** → **Codespaces** → **Create codespace on main**
2. Attendez ~3 minutes (installation automatique des outils)
3. Ouvrez le terminal et commencez les labs

### Option 2 : Installation locale
```bash
git clone https://github.com/VOTRE_USERNAME/massi-cloud-security-labs.git
cd massi-cloud-security-labs
chmod +x .devcontainer/setup.sh
./.devcontainer/setup.sh
```

## Structure du repo

```
├── .devcontainer/          # Config Codespaces (auto-setup)
├── lab-02-iam/             # Séance 2 — Audit IAM
├── lab-03-prowler/         # Séance 3 — Scan de configuration
├── lab-04-devsecops/       # Séance 4 — Docker, Terraform, CI/CD
├── lab-06-incident/        # Séance 6 — Simulation d'incident
└── fiches/                 # Fiches étudiants à imprimer
```

## Outils installés automatiquement

| Outil | Usage |
|-------|-------|
| `trivy` | Scanner de vulnérabilités (images, IaC, code) |
| `checkov` | Scanner Infrastructure as Code |
| `semgrep` | Analyse statique de code (SAST) |
| `gitleaks` | Détection de secrets |
| `hadolint` | Linter Dockerfile |
| `bandit` | Sécurité Python |
| `docker` | Conteneurs |
| `terraform` | Infrastructure as Code |
| `aws` | AWS CLI |

## Prérequis étudiants

- Un compte GitHub (gratuit)
- Un navigateur web moderne
- (Optionnel) Un compte AWS Free Tier pour les labs avancés
