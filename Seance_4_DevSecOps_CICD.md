# SÉANCE 4 — Sécurité DevSecOps et CI/CD
## Durée : 3h | Master 1 MASSI

---

> **Note pédagogique :** Cette séance est charnière. Beaucoup d'entre vous, en tant que professionnels, travaillez déjà avec des pipelines CI/CD. L'objectif ici n'est pas de vous apprendre ce qu'est le DevOps — vous le vivez — mais de vous donner les clés pour y intégrer la sécurité de manière systématique, automatisée et sans ralentir le delivery. C'est le grand défi des organisations modernes.

---

# PARTIE 1 — DevSecOps : Philosophie et Pratique (40 min)

## 4.1 — Intégrer la sécurité dans le cycle de développement

### Slide 1 : Objectifs pédagogiques
- Comprendre la philosophie DevSecOps et son impact organisationnel
- Sécuriser les pipelines CI/CD de bout en bout
- Maîtriser la sécurité de l'Infrastructure as Code
- Appréhender la sécurité des conteneurs et de la supply chain logicielle

### Slide 2 : Du "Security as a Gate" au "Security as a Guardrail"

**L'ancien modèle (encore trop courant) :**
```
Dev → Dev → Dev → Dev → [Audit Sécurité 2 semaines avant la prod]
                              │
                              ├── 47 vulnérabilités trouvées
                              ├── Deadline dépassée
                              ├── Fix bâclés sous pression
                              └── Frustration générale
```

**Le modèle DevSecOps :**
```
[Plan]──→[Code]──→[Build]──→[Test]──→[Release]──→[Deploy]──→[Operate]──→[Monitor]
  │        │        │         │         │           │          │           │
  ▼        ▼        ▼         ▼         ▼           ▼          ▼           ▼
Threat   Pre-     SAST     DAST     Signing    Config      RASP       SIEM
Model    commit   SCA      IAST     Approval   Validation  WAF        CSPM
Design   hooks    Image    Pentest  SBOM       Compliance  Runtime    Alerts
Review   Secrets  Scan     Fuzzing             Drift       Protection Incident
         Scan                                  Detection              Response
```

> **Retour d'expérience :** Dans les organisations que j'ai accompagnées, la transition vers le DevSecOps n'est pas un projet technique — c'est un changement culturel. Les outils sans la culture produisent du bruit. La culture sans les outils produit de bonnes intentions sans résultats mesurables. Il faut les deux.

### Slide 3 : Les principes fondamentaux du DevSecOps
1. **Shift Left** — Détecter les problèmes le plus tôt possible (le coût de correction est 100x plus élevé en production qu'en développement)
2. **Automate Everything** — La sécurité manuelle ne scale pas
3. **Security as Code** — Les politiques de sécurité sont du code, versionné, reviewé, testé
4. **Shared Responsibility** — La sécurité n'est pas que l'affaire de l'équipe sécurité
5. **Continuous Feedback** — Boucles de rétroaction rapides entre sécurité et développement
6. **Measure and Improve** — Métriques : MTTD, MTTR, densité de vulnérabilités, dette sécurité

### Slide 4 : La Security Champion Model
> **Question à la classe :** Dans vos organisations, qui est responsable de la sécurité du code ? Le développeur ? L'architecte ? L'équipe sécurité ?

**Réalité :** Quand personne n'est explicitement responsable, personne ne l'est réellement.

**Le modèle Security Champion :**
```
Équipe Sécurité (AppSec)
├── Définit les standards et les outils
├── Forme les Security Champions
├── Supporte les cas complexes
└── Mesure et rapporte

Security Champions (1 par équipe dev)
├── Premier point de contact sécurité
├── Review les PRs avec un œil sécurité
├── Fait remonter les problèmes complexes
├── Participe aux threat modeling sessions
└── Évangélise les bonnes pratiques

Développeurs
├── Appliquent les standards
├── Utilisent les outils intégrés au pipeline
├── Corrigent les findings dans les SLAs
└── Participent aux formations sécurité
```

### Slide 5 : Panorama des outils de sécurité dans le pipeline

| Phase | Type | Outils Open Source | Outils Commerciaux |
|-------|------|-------------------|---------------------|
| Code | **SAST** (Static Analysis) | Semgrep, SonarQube CE, Bandit (Python), ESLint Security | Snyk Code, Checkmarx, Veracode |
| Code | **Secret Scanning** | Gitleaks, TruffleHog, git-secrets | GitGuardian, GitHub Advanced Security |
| Build | **SCA** (Software Composition) | OWASP Dependency-Check, Trivy, Grype | Snyk, Mend (ex-WhiteSource), Black Duck |
| Build | **Container Scanning** | Trivy, Grype, Clair | Snyk Container, Prisma Cloud, Aqua |
| Build | **IaC Scanning** | Checkov, tfsec, KICS, Terrascan | Bridgecrew (Prisma Cloud), Snyk IaC |
| Test | **DAST** (Dynamic Analysis) | OWASP ZAP, Nuclei | Burp Suite Enterprise, Qualys WAS |
| Test | **IAST** (Interactive) | — | Contrast Security, HCL AppScan |
| Deploy | **Policy as Code** | OPA/Rego, Kyverno, Datree | Styra DAS |
| Runtime | **CWPP** | Falco, Tracee | Prisma Cloud, Aqua, Sysdig |

### Slide 6 : Pipeline CI/CD sécurisé — Exemple GitHub Actions
```yaml
name: Secure CI/CD Pipeline
on: [push, pull_request]

jobs:
  # PHASE 1 : Analyse statique (parallèle)
  secret-scanning:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          fetch-depth: 0  # historique complet pour scanner les anciens commits
      - name: TruffleHog Secret Scan
        uses: trufflesecurity/trufflehog@main
        with:
          extra_args: --only-verified

  sast:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Semgrep SAST
        uses: semgrep/semgrep-action@v1
        with:
          config: >-
            p/owasp-top-ten
            p/security-audit
            p/secrets
        env:
          SEMGREP_APP_TOKEN: ${{ secrets.SEMGREP_TOKEN }}

  # PHASE 2 : Build + Scan dépendances et images
  build-and-scan:
    needs: [secret-scanning, sast]
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      
      - name: Build Docker Image
        run: docker build -t myapp:${{ github.sha }} .
      
      - name: Trivy Vulnerability Scan
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: myapp:${{ github.sha }}
          format: sarif
          output: trivy-results.sarif
          severity: CRITICAL,HIGH
          exit-code: 1  # Fail le pipeline si CRITICAL/HIGH trouvé
      
      - name: Upload SARIF to GitHub Security
        uses: github/codeql-action/upload-sarif@v3
        with:
          sarif_file: trivy-results.sarif

  # PHASE 3 : Scan IaC
  iac-scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Checkov IaC Scan
        uses: bridgecrewio/checkov-action@master
        with:
          directory: ./terraform
          framework: terraform
          soft_fail: false  # Bloquant en cas de finding critique

  # PHASE 4 : DAST (sur environnement de staging)
  dast:
    needs: [build-and-scan, iac-scan]
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - name: OWASP ZAP Scan
        uses: zaproxy/action-full-scan@v0.11.0
        with:
          target: https://staging.myapp.com
          rules_file_name: .zap/rules.tsv

  # PHASE 5 : Signature et déploiement
  sign-and-deploy:
    needs: [dast]
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    permissions:
      id-token: write  # Pour OIDC avec AWS
    steps:
      - name: Sign Image with Cosign
        uses: sigstore/cosign-installer@v3
      - run: cosign sign myapp:${{ github.sha }}
      
      - name: Configure AWS Credentials (OIDC)
        uses: aws-actions/configure-aws-credentials@v4
        with:
          role-to-assume: arn:aws:iam::123456789:role/github-deploy
          aws-region: eu-west-1
      
      - name: Deploy to EKS
        run: |
          kubectl set image deployment/myapp myapp=myapp:${{ github.sha }}
```

> **Point d'attention pour les professionnels :** Remarquez l'usage de `id-token: write` et de l'OIDC federation — plus aucune clé AWS statique stockée dans GitHub. C'est la pratique standard en 2025-2026. Si votre pipeline utilise encore des Access Keys en secrets, c'est une dette sécurité prioritaire à adresser.

---

# PARTIE 2 — Infrastructure as Code Sécurisée (40 min)

## 4.2 — Sécuriser Terraform, CloudFormation et au-delà

### Slide 7 : IaC — Pourquoi c'est un game-changer pour la sécurité

**Avantages sécuritaires de l'IaC :**
1. **Reproductibilité** — Même configuration à chaque déploiement
2. **Auditabilité** — Chaque changement est versionné dans Git
3. **Review** — Les changements d'infrastructure passent par une Pull Request
4. **Détection précoce** — Scanner les misconfigurations AVANT le déploiement
5. **Compliance as Code** — Les politiques de sécurité sont codées et appliquées automatiquement
6. **Drift Detection** — Détecter les changements manuels non autorisés

**Mais aussi des risques :**
1. **Secrets dans le code** — Variables sensibles commitées en clair
2. **State file exposure** — Le fichier tfstate contient des secrets en clair
3. **Misconfiguration at scale** — Une erreur est répliquée partout
4. **Excessive permissions dans les modules** — Modules communautaires trop permissifs
5. **Manque de review** — "C'est juste de l'infra, pas besoin de review"

### Slide 8 : Terraform — Erreurs courantes de sécurité

**Erreur 1 : Security Group ouvert au monde**
```hcl
# ❌ MAUVAIS — SSH ouvert à tout Internet
resource "aws_security_group_rule" "ssh" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]  # ← DANGER
  security_group_id = aws_security_group.main.id
}

# ✅ BON — SSH restreint + utilisation de SSM à la place
resource "aws_security_group_rule" "ssm_https" {
  type                     = "egress"
  from_port                = 443
  to_port                  = 443
  protocol                 = "tcp"
  security_group_id        = aws_security_group.main.id
  source_security_group_id = aws_security_group.vpc_endpoints.id
}
# → Pas de SSH du tout, accès via SSM Session Manager
```

**Erreur 2 : S3 bucket sans chiffrement ni blocage public**
```hcl
# ❌ MAUVAIS
resource "aws_s3_bucket" "data" {
  bucket = "company-sensitive-data"
}

# ✅ BON
resource "aws_s3_bucket" "data" {
  bucket = "company-sensitive-data"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "data" {
  bucket = aws_s3_bucket.data.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.data_key.arn
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "data" {
  bucket                  = aws_s3_bucket.data.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "data" {
  bucket = aws_s3_bucket.data.id
  versioning_configuration {
    status = "Enabled"
  }
}
```

**Erreur 3 : State file non sécurisé**
```hcl
# ❌ State file local (pas de chiffrement, pas de locking, pas de partage)
terraform {
  backend "local" {}
}

# ✅ State file distant, chiffré, avec locking
terraform {
  backend "s3" {
    bucket         = "company-terraform-state"
    key            = "prod/infrastructure/terraform.tfstate"
    region         = "eu-west-1"
    encrypt        = true
    kms_key_id     = "arn:aws:kms:eu-west-1:123456789:key/xxx"
    dynamodb_table = "terraform-lock"  # Locking pour éviter les conflits
  }
}
```

### Slide 9 : Outils de scanning IaC

**Checkov — Le couteau suisse de l'IaC scanning :**
```bash
# Installation
pip install checkov

# Scan d'un répertoire Terraform
checkov -d ./terraform --framework terraform

# Scan avec output SARIF (pour intégration CI)
checkov -d ./terraform -o sarif --output-file results.sarif

# Scan uniquement les checks critiques
checkov -d ./terraform --check CKV_AWS_18,CKV_AWS_19,CKV_AWS_145

# Exemple de sortie :
# Passed checks: 42, Failed checks: 7, Skipped checks: 0
#
# Check: CKV_AWS_145: "Ensure that S3 Bucket has server-side-encryption"
#   FAILED for resource: aws_s3_bucket.data
#   File: /main.tf:15-18
```

**Checkov — Checks importants à connaître :**
| Check ID | Description |
|----------|-------------|
| CKV_AWS_145 | S3 bucket encryption |
| CKV_AWS_18 | S3 access logging |
| CKV_AWS_19 | S3 versioning |
| CKV_AWS_21 | S3 block public access |
| CKV_AWS_24 | Security group SSH not open to world |
| CKV_AWS_23 | Security group RDP not open to world |
| CKV_AWS_41 | IAM policy no admin access |
| CKV_AWS_40 | IAM policy no wildcard actions |
| CKV_AWS_126 | RDS encryption |
| CKV_AWS_16 | RDS encryption at rest |

**tfsec — Focalisé sur Terraform :**
```bash
# Installation
brew install tfsec

# Scan
tfsec ./terraform

# Exemple de finding :
# Result #1 HIGH
#   Resource: aws_security_group_rule.ssh
#   Message:  Security group rule allows ingress from 0.0.0.0/0 to port 22
#   Severity: HIGH
```

### Slide 10 : Policy as Code avec OPA/Rego

**Open Policy Agent (OPA)** : moteur de politique universel
**Rego** : langage déclaratif pour écrire des politiques

```rego
# policy/terraform.rego — Interdire les S3 buckets publics
package terraform.s3

deny[msg] {
    resource := input.resource.aws_s3_bucket[name]
    not has_public_access_block(name)
    msg := sprintf("S3 bucket '%s' doit avoir un public access block", [name])
}

has_public_access_block(bucket_name) {
    block := input.resource.aws_s3_bucket_public_access_block[_]
    block.bucket == bucket_name
    block.block_public_acls == true
    block.block_public_policy == true
}

# Interdire les security groups avec 0.0.0.0/0
deny[msg] {
    rule := input.resource.aws_security_group_rule[name]
    rule.cidr_blocks[_] == "0.0.0.0/0"
    rule.type == "ingress"
    msg := sprintf("Security group rule '%s' autorise le trafic depuis 0.0.0.0/0", [name])
}
```

**Intégration dans le pipeline :**
```bash
# Convertir le plan Terraform en JSON
terraform plan -out=tfplan
terraform show -json tfplan > tfplan.json

# Évaluer avec OPA
opa eval --data policy/ --input tfplan.json "data.terraform.s3.deny"
```

> **Conseil de praticien :** Commencez par des politiques non-bloquantes (warning) et passez en bloquant une fois que les équipes sont habituées. Un pipeline qui bloque dès le premier jour sans communication préalable génère du contournement, pas de la sécurité.

---

# PARTIE 3 — Sécurité des Conteneurs et Supply Chain (50 min)

## 4.3 — Conteneurs et Kubernetes

### Slide 11 : Surface d'attaque des conteneurs
```
┌──────────────────────────────────────────────────────┐
│                    SURFACE D'ATTAQUE                  │
│                                                       │
│  ┌─── Image ──────────────────────────────────────┐  │
│  │ • Base image avec vulnérabilités connues        │  │
│  │ • Dépendances non patchées                      │  │
│  │ • Secrets hardcodés dans les layers             │  │
│  │ • Malware dans les images publiques             │  │
│  └────────────────────────────────────────────────┘  │
│                                                       │
│  ┌─── Registry ───────────────────────────────────┐  │
│  │ • Images non signées                            │  │
│  │ • Accès non authentifié au registry             │  │
│  │ • Images tampérées (supply chain attack)        │  │
│  └────────────────────────────────────────────────┘  │
│                                                       │
│  ┌─── Runtime ────────────────────────────────────┐  │
│  │ • Container running as root                     │  │
│  │ • Capabilities excessives                       │  │
│  │ • Volumes sensibles montés                      │  │
│  │ • Network non segmenté                          │  │
│  │ • Container escape (vulnérabilités kernel)      │  │
│  └────────────────────────────────────────────────┘  │
│                                                       │
│  ┌─── Orchestrateur (Kubernetes) ─────────────────┐  │
│  │ • API Server exposé sans auth                   │  │
│  │ • RBAC mal configuré                            │  │
│  │ • Secrets Kubernetes en base64 (pas chiffré!)   │  │
│  │ • etcd non chiffré                              │  │
│  │ • Pod Security non appliquée                    │  │
│  └────────────────────────────────────────────────┘  │
└──────────────────────────────────────────────────────┘
```

### Slide 12 : Sécuriser les images conteneurs

**Dockerfile sécurisé — Bonnes pratiques :**
```dockerfile
# ✅ Utiliser une image de base minimale et spécifique (pas :latest)
FROM python:3.12-slim-bookworm@sha256:abc123... AS builder

# ✅ Ne pas exécuter en tant que root
RUN groupadd -r appuser && useradd -r -g appuser appuser

# ✅ Installer uniquement les dépendances nécessaires
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ✅ Multi-stage build pour réduire la surface
FROM python:3.12-slim-bookworm@sha256:abc123...
COPY --from=builder /usr/local/lib/python3.12/site-packages /usr/local/lib/python3.12/site-packages
COPY --chown=appuser:appuser ./app /app

# ✅ Utiliser un utilisateur non-root
USER appuser

# ✅ Pas de shell si pas nécessaire
# ✅ Healthcheck
HEALTHCHECK --interval=30s --timeout=3s \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/health')"

# ✅ Exposer uniquement le port nécessaire
EXPOSE 8080

ENTRYPOINT ["python", "-m", "app.main"]
```

**Scanner une image avec Trivy :**
```bash
# Scan complet (vulnérabilités + misconfigurations + secrets)
trivy image --severity HIGH,CRITICAL myapp:latest

# Exemple de sortie :
# myapp:latest (debian 12.4)
# Total: 3 (HIGH: 2, CRITICAL: 1)
#
# ┌──────────────┬────────────────┬──────────┬───────────────┐
# │   Library    │ Vulnerability  │ Severity │ Fixed Version │
# ├──────────────┼────────────────┼──────────┼───────────────┤
# │ openssl      │ CVE-2024-XXXX  │ CRITICAL │ 3.0.13-1      │
# │ curl         │ CVE-2024-YYYY  │ HIGH     │ 8.5.0-2       │
# │ python3.12   │ CVE-2024-ZZZZ  │ HIGH     │ 3.12.3-1      │
# └──────────────┴────────────────┴──────────┴───────────────┘
```

### Slide 13 : Kubernetes — Pod Security Standards (PSS)

**Trois niveaux de sécurité (remplacent les PodSecurityPolicies dépréciées) :**

| Niveau | Description | Usage |
|--------|-------------|-------|
| **Privileged** | Aucune restriction | System pods, monitoring |
| **Baseline** | Restrictions minimales | La plupart des workloads |
| **Restricted** | Restrictions maximales | Workloads sensibles |

**Appliquer au niveau du namespace :**
```yaml
apiVersion: v1
kind: Namespace
metadata:
  name: production
  labels:
    # Enforce = bloque les pods non conformes
    pod-security.kubernetes.io/enforce: restricted
    pod-security.kubernetes.io/enforce-version: latest
    # Warn = log un warning
    pod-security.kubernetes.io/warn: restricted
    # Audit = enregistre dans les audit logs
    pod-security.kubernetes.io/audit: restricted
```

**Pod conforme au niveau "restricted" :**
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: secure-app
spec:
  securityContext:
    runAsNonRoot: true
    seccompProfile:
      type: RuntimeDefault
  containers:
  - name: app
    image: myapp:v1.2.3@sha256:abc123...  # Image pinned par digest
    securityContext:
      allowPrivilegeEscalation: false
      readOnlyRootFilesystem: true
      runAsUser: 1000
      capabilities:
        drop:
          - ALL
    resources:
      limits:
        cpu: "500m"
        memory: "256Mi"
      requests:
        cpu: "100m"
        memory: "128Mi"
    volumeMounts:
    - name: tmp
      mountPath: /tmp
  volumes:
  - name: tmp
    emptyDir: {}
  automountServiceAccountToken: false  # Pas de token SA si pas nécessaire
```

### Slide 14 : Admission Controllers — Le garde-fou de Kubernetes

**Kyverno — Policy engine pour Kubernetes :**
```yaml
# Politique : interdire les conteneurs root
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  name: require-non-root
spec:
  validationFailureAction: Enforce  # Bloquant
  background: true
  rules:
  - name: check-non-root
    match:
      any:
      - resources:
          kinds:
          - Pod
    validate:
      message: "Les conteneurs doivent s'exécuter en tant que non-root"
      pattern:
        spec:
          containers:
          - securityContext:
              runAsNonRoot: true

---
# Politique : exiger des images signées
apiVersion: kyverno.io/v1
kind: ClusterPolicy
metadata:
  name: verify-image-signature
spec:
  validationFailureAction: Enforce
  rules:
  - name: verify-cosign-signature
    match:
      any:
      - resources:
          kinds:
          - Pod
    verifyImages:
    - imageReferences:
      - "myregistry.io/*"
      attestors:
      - entries:
        - keyless:
            subject: "https://github.com/myorg/*"
            issuer: "https://token.actions.githubusercontent.com"
```

## 4.4 — Software Supply Chain Security

### Slide 15 : La supply chain logicielle — Le maillon faible

**Anatomie d'une attaque supply chain :**
```
Attaquant compromet       Le package malveillant       Vos applications
un package populaire  →   est téléchargé par votre →   sont compromises
(ou un de ses            CI/CD (npm install,           lors du build
 mainteneurs)            pip install, etc.)            ou du runtime
```

**Incidents marquants :**
| Incident | Vecteur | Impact |
|----------|---------|--------|
| SolarWinds (2020) | Build system compromise | 18 000+ organisations |
| Codecov (2021) | Script d'upload CI modifié | Exfiltration de secrets CI |
| ua-parser-js (2021) | NPM package hijack | 7M+ téléchargements/semaine |
| colors.js (2022) | Maintainer sabotage | Boucle infinie dans les apps |
| 3CX (2023) | Compromission via une dépendance | 600 000+ entreprises |
| xz-utils (2024) | Ingénierie sociale du mainteneur | Backdoor SSH dans Linux |
| tj-actions (2025) | GitHub Action compromise | Exfiltration de secrets CI |

> **Réflexion pour la classe :** L'incident xz-utils nous enseigne quelque chose de profond : un attaquant a passé **2 ans** à gagner la confiance d'un mainteneur open source avant d'insérer une backdoor. Aucun outil technique n'aurait détecté ça. La supply chain security est un problème **socio-technique**.

### Slide 16 : SBOM — Software Bill of Materials

**SBOM = liste exhaustive de tous les composants d'un logiciel**

Comme la liste d'ingrédients sur un produit alimentaire, mais pour le logiciel.

**Formats standards :**
- **SPDX** (Linux Foundation) — ISO/IEC 5962:2021
- **CycloneDX** (OWASP) — plus orienté sécurité

**Générer un SBOM :**
```bash
# Avec Syft (Anchore)
syft myapp:latest -o cyclonedx-json > sbom.json

# Avec Trivy
trivy image --format cyclonedx --output sbom.json myapp:latest

# Exemple de sortie CycloneDX (simplifié) :
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "components": [
    {
      "type": "library",
      "name": "express",
      "version": "4.18.2",
      "purl": "pkg:npm/express@4.18.2",
      "hashes": [{"alg": "SHA-256", "content": "abc..."}]
    },
    {
      "type": "library",
      "name": "lodash",
      "version": "4.17.21",
      "purl": "pkg:npm/lodash@4.17.21",
      "licenses": [{"id": "MIT"}]
    }
  ]
}
```

**Usage du SBOM :**
1. **Vulnerability Management** — Scanner le SBOM pour des CVE connues
2. **License Compliance** — Vérifier les licences open source
3. **Incident Response** — "Sommes-nous affectés par cette CVE ?" → réponse en minutes
4. **Regulatory Compliance** — Exigé par le US Executive Order on Cybersecurity (2021) et le EU Cyber Resilience Act

### Slide 17 : SLSA Framework — Niveaux de maturité de la supply chain

**SLSA (Supply chain Levels for Software Artifacts) — prononcé "salsa" :**

| Niveau | Exigences | Protection contre |
|--------|-----------|-------------------|
| **SLSA 1** | Provenance documentée (qui a buildé quoi) | Rien — baseline de documentation |
| **SLSA 2** | Build service hébergé + provenance signée | Modification après le build |
| **SLSA 3** | Build service durci + provenance non-falsifiable | Compromission du build service |
| **SLSA 4** | Revue par 2 personnes + build hermétique | Menace interne, supply chain compromise |

**Sigstore — Signer et vérifier les artefacts :**
```bash
# Signer une image conteneur avec Cosign (keyless)
cosign sign --yes myregistry.io/myapp:v1.2.3

# La signature utilise OIDC (GitHub, Google, etc.) — pas de clé à gérer
# L'identité du signataire est enregistrée dans Rekor (transparency log)

# Vérifier une image
cosign verify \
  --certificate-identity "https://github.com/myorg/myapp/.github/workflows/build.yml@refs/heads/main" \
  --certificate-oidc-issuer "https://token.actions.githubusercontent.com" \
  myregistry.io/myapp:v1.2.3

# Résultat : ✅ Verified OK — L'image a été buildée par ce workflow GitHub
```

### Slide 18 : Protection du pipeline CI/CD lui-même

**Le pipeline CI/CD est un actif critique — il a accès à tout :**
- Secrets (API keys, tokens de déploiement)
- Code source
- Infrastructure de production
- Registries d'images

**Menaces sur le pipeline :**
```
┌── Compromise du SCM ────────────────────────────────────┐
│ • Accès non autorisé au repo                            │
│ • PR malveillante (le code du PR s'exécute dans la CI!) │
│ • Branch protection insuffisante                        │
└─────────────────────────────────────────────────────────┘
┌── Compromise du CI/CD ──────────────────────────────────┐
│ • Secrets injectés dans les logs                        │
│ • GitHub Actions / plugins tiers malveillants           │
│ • Runners partagés entre projets (cross-contamination)  │
│ • Exfiltration via build artifacts                      │
└─────────────────────────────────────────────────────────┘
┌── Compromise du registry ───────────────────────────────┐
│ • Image overwrite (tag mutable)                         │
│ • Accès en écriture trop large                          │
│ • Pas de signature d'image                              │
└─────────────────────────────────────────────────────────┘
```

**Checklist de sécurisation CI/CD :**
- [ ] Branch protection : require PR, require reviews, require status checks
- [ ] Signed commits obligatoires
- [ ] Secrets : utiliser un vault externe (HashiCorp Vault, AWS Secrets Manager), pas les secrets du CI
- [ ] OIDC federation au lieu de clés statiques pour les accès Cloud
- [ ] Pin les Actions/plugins par SHA, pas par tag (`uses: actions/checkout@abc123`)
- [ ] Runners éphémères (détruit après chaque job)
- [ ] Séparer les runners par niveau de sensibilité
- [ ] Auditer les permissions des tokens GitHub (GITHUB_TOKEN)
- [ ] Logs : ne jamais logger les secrets (masking automatique)
- [ ] Images : tags immutables + signatures + SBOM

---

# PARTIE 4 — Atelier Pratique (30 min)

## Atelier : Scanner un dépôt IaC et un pipeline CI/CD

### Exercice 1 : Audit d'un Dockerfile (10 min)

**Analysez ce Dockerfile et listez toutes les failles :**
```dockerfile
FROM ubuntu:latest
RUN apt-get update && apt-get install -y python3 python3-pip curl wget
ENV DATABASE_PASSWORD=SuperSecret123!
ENV AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
ENV AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
COPY . /app
WORKDIR /app
RUN pip3 install -r requirements.txt
EXPOSE 22 80 443 3306 8080
CMD ["python3", "app.py"]
```

**Failles à identifier :**
| # | Faille | Sévérité |
|---|--------|----------|
| 1 | `ubuntu:latest` — tag mutable, pas de digest | Haute |
| 2 | Image de base trop large (ubuntu au lieu de slim/distroless) | Moyenne |
| 3 | Secrets en variables d'environnement (DATABASE_PASSWORD) | **Critique** |
| 4 | AWS credentials hardcodés | **Critique** |
| 5 | `COPY . /app` — copie tout, y compris .git, .env, etc. | Haute |
| 6 | Pas de .dockerignore | Moyenne |
| 7 | Exécution en tant que root (pas de USER) | Haute |
| 8 | Ports excessifs exposés (22, 3306) | Haute |
| 9 | Pas de multi-stage build | Moyenne |
| 10 | Pas de HEALTHCHECK | Faible |

### Exercice 2 : Audit d'un pipeline GitHub Actions (10 min)

**Analysez ce workflow et identifiez les risques :**
```yaml
name: Deploy
on:
  pull_request_target:
    types: [opened, synchronize]

permissions: write-all

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@main
        with:
          ref: ${{ github.event.pull_request.head.sha }}
      
      - run: |
          echo "Deploying PR #${{ github.event.pull_request.number }}"
          echo "Title: ${{ github.event.pull_request.title }}"
      
      - uses: some-org/deploy-action@v2
      
      - name: Deploy
        env:
          AWS_ACCESS_KEY_ID: ${{ secrets.AWS_KEY }}
          AWS_SECRET_ACCESS_KEY: ${{ secrets.AWS_SECRET }}
        run: |
          cd terraform
          terraform init
          terraform apply -auto-approve
```

**Risques à identifier :**
| # | Risque | Explication |
|---|--------|-------------|
| 1 | `pull_request_target` + checkout du PR | **Critique** : exécute le code du PR avec les secrets du repo cible (Pwn Request) |
| 2 | `permissions: write-all` | Haute : permissions excessives sur le GITHUB_TOKEN |
| 3 | `actions/checkout@main` | Haute : tag mutable, pourrait être remplacé par une version malveillante |
| 4 | Injection dans `echo "Title: ${{ ... }}"` | Haute : command injection si le titre du PR contient des commandes shell |
| 5 | `some-org/deploy-action@v2` | Moyenne : action tierce sans hash pin |
| 6 | AWS credentials statiques | Moyenne : devrait utiliser OIDC |
| 7 | `terraform apply -auto-approve` sur un PR | **Critique** : déploie en prod sur un simple PR ! |

### Exercice 3 : Discussion en groupe (10 min)

> "Dans vos organisations, quels éléments du DevSecOps sont déjà en place ? Quels sont les principaux freins à l'adoption ? Comment les avez-vous surmontés — ou comment comptez-vous les surmonter ?"

Points de discussion guidés :
- Résistance culturelle des développeurs ?
- Faux positifs et fatigue d'alertes ?
- Choix entre outils open source et commerciaux ?
- Comment mesurer le ROI du DevSecOps ?

---

# Ressources complémentaires
- **OWASP DevSecOps Guideline** : owasp.org/www-project-devsecops-guideline
- **SLSA Framework** : slsa.dev
- **Sigstore** : sigstore.dev
- **CIS Software Supply Chain Security Guide**
- **NIST SSDF** (Secure Software Development Framework) : SP 800-218
- **Semgrep Rules** : semgrep.dev/explore (règles communautaires)

---

# Devoir pour la prochaine séance
- Installer Trivy et scanner une image Docker de votre choix → rapport des 5 vulnérabilités les plus critiques
- Créer un Dockerfile sécurisé en appliquant les bonnes pratiques vues en cours
- Lire le NIST SSDF (SP 800-218) — sections sur la vérification du logiciel
