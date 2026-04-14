# LABS PRATIQUES DÉTAILLÉS
## Sécurité des Systèmes d'Information et Cloud Computing | Master 1 MASSI

---

> **Prérequis techniques pour les labs :**
> - Un compte AWS Free Tier (ou sandbox fourni par l'université)
> - AWS CLI installé et configuré
> - Docker Desktop installé
> - Git installé
> - Un éditeur de code (VS Code recommandé)
> - Terraform installé (v1.5+)
> - Python 3.10+

---

# LAB 1 — Audit de Configuration AWS avec Prowler
## Séance 3 | Durée : 45 min | Difficulté : ★★☆

### Objectif
Scanner un compte AWS avec Prowler, analyser les résultats, et prioriser les remédiations.

### Étape 1 : Installation de Prowler
```bash
# Option A : via pip
pip install prowler

# Option B : via Docker
docker pull toniblyx/prowler:latest

# Vérifier l'installation
prowler --version
```

### Étape 2 : Configuration des credentials AWS
```bash
# Vérifier que vos credentials fonctionnent
aws sts get-caller-identity

# Résultat attendu :
# {
#     "UserId": "AIDAXXXXXXXXXXXXXXXXX",
#     "Account": "123456789012",
#     "Arn": "arn:aws:iam::123456789012:user/student"
# }
```

### Étape 3 : Lancer un scan ciblé
```bash
# Scan complet (peut prendre 30-60 min)
prowler aws

# Scan ciblé sur les checks les plus critiques (recommandé pour le lab)
prowler aws --checks-file checks-to-run.txt

# Scan par service spécifique
prowler aws --service s3 iam ec2 cloudtrail

# Scan avec output HTML
prowler aws --service s3 iam --output-formats html
```

### Étape 4 : Analyser les résultats

**Créer le fichier d'analyse :**
```
Pour chaque finding CRITICAL ou HIGH, documenter :

┌─────────────────────────────────────────────────────────┐
│ Finding ID : ________________                            │
│ Sévérité   : □ CRITICAL  □ HIGH  □ MEDIUM  □ LOW       │
│ Service    : ________________                            │
│ Ressource  : ________________                            │
│                                                          │
│ Description du problème :                                │
│ ____________________________________________             │
│                                                          │
│ Risque si non corrigé :                                  │
│ ____________________________________________             │
│                                                          │
│ Remediation recommandée :                                │
│ ____________________________________________             │
│                                                          │
│ Commande CLI de remediation :                            │
│ ____________________________________________             │
│                                                          │
│ Framework de référence : □ CIS  □ NIST  □ ISO 27001     │
│ Contrôle : ________________                              │
└─────────────────────────────────────────────────────────┘
```

### Étape 5 : Remédier aux findings critiques

**Exemple — CloudTrail non activé :**
```bash
# Vérifier l'état de CloudTrail
aws cloudtrail describe-trails
aws cloudtrail get-trail-status --name management-trail

# Créer un trail si inexistant
aws s3 mb s3://my-cloudtrail-logs-$(aws sts get-caller-identity --query Account --output text)

aws cloudtrail create-trail \
  --name management-trail \
  --s3-bucket-name my-cloudtrail-logs-$(aws sts get-caller-identity --query Account --output text) \
  --is-multi-region-trail \
  --enable-log-file-validation

aws cloudtrail start-logging --name management-trail
```

**Exemple — S3 bucket sans chiffrement :**
```bash
# Identifier les buckets sans chiffrement
aws s3api list-buckets --query 'Buckets[].Name' --output text | \
while read bucket; do
  echo "--- $bucket ---"
  aws s3api get-bucket-encryption --bucket $bucket 2>&1
done

# Activer le chiffrement par défaut
aws s3api put-bucket-encryption --bucket MON-BUCKET \
  --server-side-encryption-configuration '{
    "Rules": [{"ApplyServerSideEncryptionByDefault": {"SSEAlgorithm": "AES256"}}]
  }'
```

### Livrable
Rapport PDF avec :
1. Résumé exécutif (5 lignes)
2. Tableau des 10 findings les plus critiques avec remédiations
3. Score de conformité CIS avant/après remediation
4. Recommandations pour l'amélioration continue

---

# LAB 2 — Construction d'un Pipeline CI/CD Sécurisé
## Séance 4 | Durée : 60 min | Difficulté : ★★★

### Objectif
Créer un pipeline GitHub Actions complet avec scanning de sécurité intégré.

### Étape 1 : Préparer le projet
```bash
# Créer un nouveau repo
mkdir secure-webapp && cd secure-webapp
git init

# Créer une application web simple (Python/Flask)
mkdir app
```

**Fichier `app/main.py` :**
```python
from flask import Flask, request, jsonify
import os

app = Flask(__name__)

@app.route('/health')
def health():
    return jsonify({"status": "healthy"})

@app.route('/api/users', methods=['GET'])
def get_users():
    # Simulation - en production, utiliser un ORM avec requêtes paramétrées
    return jsonify({"users": []})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
```

**Fichier `requirements.txt` :**
```
flask==3.0.3
gunicorn==22.0.0
```

### Étape 2 : Créer un Dockerfile sécurisé
```dockerfile
# Fichier : Dockerfile
FROM python:3.12-slim-bookworm AS builder

WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.12-slim-bookworm

# Créer un utilisateur non-root
RUN groupadd -r appuser && useradd -r -g appuser -d /app -s /sbin/nologin appuser

# Copier les dépendances depuis le builder
COPY --from=builder /install /usr/local

# Copier l'application
WORKDIR /app
COPY --chown=appuser:appuser app/ .

# Utilisateur non-root
USER appuser

# Healthcheck
HEALTHCHECK --interval=30s --timeout=3s \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/health')" || exit 1

EXPOSE 8080

ENTRYPOINT ["gunicorn", "--bind", "0.0.0.0:8080", "--workers", "2", "main:app"]
```

**Fichier `.dockerignore` :**
```
.git
.github
.env
*.md
__pycache__
.pytest_cache
tests/
```

### Étape 3 : Créer le pipeline sécurisé

**Fichier `.github/workflows/secure-pipeline.yml` :**
```yaml
name: Secure CI/CD Pipeline

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

permissions:
  contents: read
  security-events: write

jobs:
  # JOB 1 : Secret Scanning
  secrets-scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11 # v4.1.1
        with:
          fetch-depth: 0
      
      - name: TruffleHog Secret Scan
        uses: trufflesecurity/trufflehog@main
        with:
          extra_args: --only-verified --results=verified

  # JOB 2 : SAST (Static Analysis)
  sast:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11
      
      - name: Semgrep SAST Scan
        uses: semgrep/semgrep-action@713efdd66eab45df42a4e02b5ca5fced33185a6a # v1
        with:
          config: >-
            p/python
            p/owasp-top-ten
            p/security-audit
      
      - name: Bandit Python Security
        run: |
          pip install bandit
          bandit -r app/ -f json -o bandit-results.json || true
          cat bandit-results.json

  # JOB 3 : Dependency Check (SCA)
  dependency-check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11
      
      - name: Install dependencies
        run: pip install -r requirements.txt
      
      - name: Safety Check (Python dependencies)
        run: |
          pip install safety
          safety check --json || true
      
      - name: pip-audit
        run: |
          pip install pip-audit
          pip-audit -r requirements.txt || true

  # JOB 4 : Build & Container Scan
  build-and-scan:
    needs: [secrets-scan, sast, dependency-check]
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11
      
      - name: Build Docker Image
        run: docker build -t secure-webapp:${{ github.sha }} .
      
      - name: Trivy Container Scan
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: secure-webapp:${{ github.sha }}
          format: table
          exit-code: 1
          severity: CRITICAL,HIGH
      
      - name: Trivy SBOM Generation
        uses: aquasecurity/trivy-action@master
        with:
          image-ref: secure-webapp:${{ github.sha }}
          format: cyclonedx
          output: sbom.json
      
      - name: Upload SBOM
        uses: actions/upload-artifact@v4
        with:
          name: sbom
          path: sbom.json

  # JOB 5 : Dockerfile Lint
  dockerfile-lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@b4ffde65f46336ab88eb53be808477a3936bae11
      
      - name: Hadolint Dockerfile Lint
        uses: hadolint/hadolint-action@v3.1.0
        with:
          dockerfile: Dockerfile
          failure-threshold: warning
```

### Étape 4 : Introduire des vulnérabilités volontaires pour tester

**Créer `app/vulnerable.py` (fichier volontairement vulnérable) :**
```python
# CE FICHIER CONTIENT DES VULNÉRABILITÉS VOLONTAIRES POUR LE LAB
# NE PAS UTILISER EN PRODUCTION

import os
import subprocess

# Vulnérabilité 1 : Command Injection
def ping_host(hostname):
    result = os.system("ping -c 1 " + hostname)  # VULN: command injection
    return result

# Vulnérabilité 2 : SQL Injection
def get_user(username):
    query = "SELECT * FROM users WHERE name = '" + username + "'"  # VULN: SQL injection
    return query

# Vulnérabilité 3 : Hardcoded secret
API_KEY = "sk-1234567890abcdef"  # VULN: hardcoded secret
DATABASE_PASSWORD = "P@ssw0rd123!"  # VULN: hardcoded password

# Vulnérabilité 4 : Insecure deserialization
import pickle
def load_data(data):
    return pickle.loads(data)  # VULN: insecure deserialization

# Vulnérabilité 5 : Path traversal
def read_file(filename):
    with open("/data/" + filename) as f:  # VULN: path traversal
        return f.read()
```

### Étape 5 : Analyser les résultats et corriger

**Grille d'analyse :**

| Vulnérabilité | Détectée par quel outil ? | Sévérité | Correction |
|---|---|---|---|
| Command injection | Semgrep, Bandit | CRITICAL | Utiliser subprocess avec liste d'arguments |
| SQL injection | Semgrep, Bandit | CRITICAL | Utiliser des requêtes paramétrées / ORM |
| Hardcoded secrets | TruffleHog, Semgrep | HIGH | Utiliser un vault / variables d'environnement sécurisées |
| Insecure deserialization | Bandit | HIGH | Utiliser json.loads() au lieu de pickle |
| Path traversal | Semgrep | HIGH | Valider et sanitiser le chemin du fichier |

### Livrable
1. Repository GitHub avec le pipeline fonctionnel
2. Captures d'écran des résultats de chaque outil
3. Fichier `vulnerable.py` corrigé avec commentaires expliquant chaque correction
4. Rapport : quel outil a détecté quoi ? Quels faux positifs ? Quel est le meilleur workflow ?

---

# LAB 3 — Scan IaC avec Checkov et Terraform
## Séance 4 | Durée : 45 min | Difficulté : ★★★

### Objectif
Scanner du code Terraform pour détecter des misconfigurations et les corriger.

### Étape 1 : Installation
```bash
pip install checkov
terraform --version  # Vérifier que Terraform est installé
```

### Étape 2 : Créer une infrastructure volontairement vulnérable

**Fichier `terraform/main.tf` :**
```hcl
provider "aws" {
  region = "eu-west-3"
}

# RESSOURCE 1 : S3 Bucket (vulnérable)
resource "aws_s3_bucket" "data" {
  bucket = "company-sensitive-data-lab"
  # Manque : encryption, versioning, public access block, logging
}

# RESSOURCE 2 : Security Group (vulnérable)
resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "Web security group"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # SSH ouvert au monde
  }

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # RDP ouvert au monde
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# RESSOURCE 3 : EC2 Instance (vulnérable)
resource "aws_instance" "web" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.micro"

  vpc_security_group_ids = [aws_security_group.web.id]

  # Manque : encryption EBS, IMDSv2, monitoring
  # Manque : IAM role au lieu de clés

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "optional"  # IMDSv1 activé (vulnérable)
  }

  tags = {
    Name = "web-server"
  }
}

# RESSOURCE 4 : RDS Database (vulnérable)
resource "aws_db_instance" "main" {
  allocated_storage    = 20
  engine               = "mysql"
  engine_version       = "8.0"
  instance_class       = "db.t3.micro"
  db_name              = "appdb"
  username             = "admin"
  password             = "SuperSecret123!"  # Mot de passe en clair !
  publicly_accessible  = true               # Accessible depuis Internet !
  skip_final_snapshot  = true
  # Manque : encryption, backup, multi-AZ, IAM auth
}

# RESSOURCE 5 : IAM Policy (vulnérable)
resource "aws_iam_policy" "developer" {
  name        = "DeveloperPolicy"
  description = "Developer access"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "*"
        Resource = "*"
      }
    ]
  })
}

# RESSOURCE 6 : CloudWatch Log Group (vulnérable)
resource "aws_cloudwatch_log_group" "app" {
  name = "/app/logs"
  # Manque : encryption, retention
}
```

### Étape 3 : Scanner avec Checkov
```bash
cd terraform

# Scan complet
checkov -d . --framework terraform

# Scan avec output détaillé
checkov -d . --framework terraform --compact

# Scan avec output JSON pour analyse
checkov -d . --framework terraform -o json > checkov-results.json
```

### Étape 4 : Analyser et corriger

**Créer `terraform/main_secure.tf` avec toutes les corrections :**
```hcl
# Version corrigée — à compléter par les étudiants

# S3 Bucket sécurisé
resource "aws_s3_bucket" "data_secure" {
  bucket = "company-sensitive-data-lab-secure"
}

resource "aws_s3_bucket_versioning" "data_secure" {
  bucket = aws_s3_bucket.data_secure.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "data_secure" {
  bucket = aws_s3_bucket.data_secure.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
    }
    bucket_key_enabled = true
  }
}

resource "aws_s3_bucket_public_access_block" "data_secure" {
  bucket                  = aws_s3_bucket.data_secure.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_logging" "data_secure" {
  bucket        = aws_s3_bucket.data_secure.id
  target_bucket = aws_s3_bucket.data_secure.id
  target_prefix = "access-logs/"
}

# Les étudiants doivent corriger les autres ressources...
# (Security Group, EC2, RDS, IAM Policy, CloudWatch)
```

### Étape 5 : Re-scanner et comparer
```bash
# Scanner la version sécurisée
checkov -d . --framework terraform --file main_secure.tf

# Comparer les scores : avant vs après
```

### Livrable
1. Tableau comparatif : findings avant/après pour chaque ressource
2. Fichier `main_secure.tf` complet et fonctionnel
3. Commande Checkov et résultats (capture ou export JSON)
4. Analyse : quels checks Checkov sont les plus pertinents pour votre contexte professionnel ?

---

# LAB 4 — Sécurité des Conteneurs et Kubernetes
## Séance 4 | Durée : 45 min | Difficulté : ★★★

### Objectif
Scanner des images Docker, analyser les vulnérabilités et appliquer les Pod Security Standards Kubernetes.

### Étape 1 : Scanner des images avec Trivy
```bash
# Installer Trivy
# Linux
curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b /usr/local/bin

# macOS
brew install trivy

# Scanner une image populaire
trivy image nginx:latest

# Scanner avec filtre de sévérité
trivy image --severity HIGH,CRITICAL python:3.12

# Scanner et générer un SBOM
trivy image --format cyclonedx --output sbom-nginx.json nginx:latest

# Scanner un Dockerfile
trivy config Dockerfile

# Comparer : image standard vs image slim vs image distroless
trivy image python:3.12
trivy image python:3.12-slim
trivy image gcr.io/distroless/python3
```

### Étape 2 : Créer une image sécurisée vs non-sécurisée

**Image NON sécurisée (`Dockerfile.insecure`) :**
```dockerfile
FROM ubuntu:latest
RUN apt-get update && apt-get install -y python3 python3-pip nginx curl wget vim nano
ENV SECRET_KEY=mysupersecretkey123
COPY . /app
RUN pip3 install flask
EXPOSE 22 80 443 8080
CMD ["python3", "/app/main.py"]
```

**Image SÉCURISÉE (`Dockerfile.secure`) :**
```dockerfile
FROM python:3.12-slim-bookworm AS builder
WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

FROM python:3.12-slim-bookworm
RUN groupadd -r app && useradd -r -g app -d /app -s /sbin/nologin app
COPY --from=builder /install /usr/local
WORKDIR /app
COPY --chown=app:app app/ .
USER app
HEALTHCHECK --interval=30s --timeout=3s CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8080/health')"
EXPOSE 8080
ENTRYPOINT ["python", "main.py"]
```

```bash
# Builder et scanner les deux
docker build -f Dockerfile.insecure -t app:insecure .
docker build -f Dockerfile.secure -t app:secure .

trivy image app:insecure --severity HIGH,CRITICAL
trivy image app:secure --severity HIGH,CRITICAL

# Comparer la taille et le nombre de vulnérabilités
docker images | grep app
```

### Étape 3 : Manifestes Kubernetes — sécurisé vs non-sécurisé

**Pod NON sécurisé (`pod-insecure.yaml`) :**
```yaml
apiVersion: v1
kind: Pod
metadata:
  name: insecure-app
spec:
  containers:
  - name: app
    image: app:latest
    securityContext:
      privileged: true
      runAsUser: 0
    ports:
    - containerPort: 8080
    volumeMounts:
    - name: host-root
      mountPath: /host
  volumes:
  - name: host-root
    hostPath:
      path: /
```

**Pod SÉCURISÉ (`pod-secure.yaml`) :**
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
  automountServiceAccountToken: false
  containers:
  - name: app
    image: app:v1.2.3@sha256:abc123def456...
    securityContext:
      allowPrivilegeEscalation: false
      readOnlyRootFilesystem: true
      runAsUser: 1000
      capabilities:
        drop: ["ALL"]
    ports:
    - containerPort: 8080
    resources:
      limits:
        cpu: "500m"
        memory: "256Mi"
      requests:
        cpu: "100m"
        memory: "128Mi"
    livenessProbe:
      httpGet:
        path: /health
        port: 8080
      initialDelaySeconds: 5
    volumeMounts:
    - name: tmp
      mountPath: /tmp
  volumes:
  - name: tmp
    emptyDir:
      sizeLimit: 100Mi
```

### Étape 4 : Scanner les manifestes K8s avec Trivy
```bash
# Scanner les fichiers YAML Kubernetes
trivy config pod-insecure.yaml
trivy config pod-secure.yaml

# Scanner avec Checkov
checkov -f pod-insecure.yaml --framework kubernetes
checkov -f pod-secure.yaml --framework kubernetes
```

### Livrable
1. Tableau comparatif : image insecure vs secure (taille, vulnérabilités, best practices)
2. Pod insecure vs secure (findings Trivy/Checkov)
3. Analyse : quels sont les 5 contrôles Kubernetes les plus importants et pourquoi ?

---

# LAB 5 — Simulation d'Incident Response Cloud
## Séance 6 | Durée : 60 min | Difficulté : ★★★★

### Objectif
Simuler un incident Cloud complet : détection, investigation, containment, et rapport.

### Scénario
> **Contexte :** Vous êtes l'équipe SOC de "DataCorp". Le monitoring a détecté des activités suspectes. Les logs CloudTrail suivants vous sont fournis.

### Étape 1 : Analyser les logs CloudTrail

**Les logs suivants sont fournis (format simplifié). Construire la timeline d'attaque :**

```json
[
  {
    "eventTime": "2025-03-15T08:30:00Z",
    "eventName": "ConsoleLogin",
    "userIdentity": {"userName": "dev-alice"},
    "sourceIPAddress": "203.0.113.50",
    "responseElements": {"ConsoleLogin": "Success"},
    "additionalEventData": {"MFAUsed": "No"}
  },
  {
    "eventTime": "2025-03-15T08:32:00Z",
    "eventName": "CreateAccessKey",
    "userIdentity": {"userName": "dev-alice"},
    "sourceIPAddress": "203.0.113.50",
    "responseElements": {"accessKey": {"accessKeyId": "AKIANEWKEY123"}}
  },
  {
    "eventTime": "2025-03-15T08:35:00Z",
    "eventName": "AttachUserPolicy",
    "userIdentity": {"userName": "dev-alice"},
    "sourceIPAddress": "203.0.113.50",
    "requestParameters": {
      "policyArn": "arn:aws:iam::aws:policy/AdministratorAccess",
      "userName": "dev-alice"
    }
  },
  {
    "eventTime": "2025-03-15T08:37:00Z",
    "eventName": "CreateUser",
    "userIdentity": {"userName": "dev-alice"},
    "sourceIPAddress": "203.0.113.50",
    "requestParameters": {"userName": "svc-monitoring-agent"}
  },
  {
    "eventTime": "2025-03-15T08:37:30Z",
    "eventName": "CreateAccessKey",
    "userIdentity": {"userName": "dev-alice"},
    "sourceIPAddress": "203.0.113.50",
    "responseElements": {"accessKey": {"userName": "svc-monitoring-agent"}}
  },
  {
    "eventTime": "2025-03-15T08:38:00Z",
    "eventName": "AttachUserPolicy",
    "userIdentity": {"userName": "dev-alice"},
    "sourceIPAddress": "203.0.113.50",
    "requestParameters": {
      "policyArn": "arn:aws:iam::aws:policy/AdministratorAccess",
      "userName": "svc-monitoring-agent"
    }
  },
  {
    "eventTime": "2025-03-15T08:40:00Z",
    "eventName": "RunInstances",
    "userIdentity": {"userName": "svc-monitoring-agent"},
    "sourceIPAddress": "198.51.100.23",
    "requestParameters": {
      "instanceType": "p3.16xlarge",
      "minCount": 5,
      "maxCount": 5
    },
    "awsRegion": "us-east-1"
  },
  {
    "eventTime": "2025-03-15T08:40:30Z",
    "eventName": "RunInstances",
    "userIdentity": {"userName": "svc-monitoring-agent"},
    "sourceIPAddress": "198.51.100.23",
    "requestParameters": {
      "instanceType": "p3.16xlarge",
      "minCount": 5,
      "maxCount": 5
    },
    "awsRegion": "ap-southeast-1"
  },
  {
    "eventTime": "2025-03-15T08:45:00Z",
    "eventName": "GetObject",
    "userIdentity": {"userName": "svc-monitoring-agent"},
    "sourceIPAddress": "198.51.100.23",
    "requestParameters": {"bucketName": "datacorp-customer-pii"},
    "additionalInfo": "1847 objects accessed"
  },
  {
    "eventTime": "2025-03-15T08:50:00Z",
    "eventName": "StopLogging",
    "userIdentity": {"userName": "svc-monitoring-agent"},
    "sourceIPAddress": "198.51.100.23",
    "requestParameters": {"name": "datacorp-main-trail"}
  },
  {
    "eventTime": "2025-03-15T08:55:00Z",
    "eventName": "DeleteTrail",
    "userIdentity": {"userName": "svc-monitoring-agent"},
    "sourceIPAddress": "198.51.100.23",
    "requestParameters": {"name": "datacorp-backup-trail"}
  }
]
```

### Étape 2 : Construire la timeline MITRE ATT&CK

**Template à remplir :**
```
| Heure | Événement | Tactique MITRE | Technique MITRE | ID |
|-------|-----------|---------------|-----------------|-----|
| 08:30 | Console Login sans MFA | ? | ? | ? |
| 08:32 | ? | ? | ? | ? |
| ... | ... | ... | ... | ... |
```

### Étape 3 : Rédiger les commandes de containment
```bash
# Pour chaque action, écrire la commande AWS CLI exacte
# 1. Révoquer les sessions de dev-alice
# 2. Désactiver les Access Keys
# 3. Supprimer le backdoor user
# 4. Isoler les instances suspectes
# 5. Réactiver les trails CloudTrail
# 6. ...
```

### Étape 4 : Rédiger le rapport d'incident

**Template de rapport :**
```
═══════════════════════════════════════════════════
       RAPPORT D'INCIDENT DE SÉCURITÉ
       Référence : IR-2025-003
═══════════════════════════════════════════════════

1. RÉSUMÉ EXÉCUTIF
   Date/heure de détection : 
   Sévérité : P1 / P2 / P3 / P4
   Type d'incident : 
   Impact estimé :
   Statut : En cours / Contenu / Résolu / Clos

2. CHRONOLOGIE
   (Tableau minute par minute)

3. IMPACT
   - Systèmes affectés :
   - Données compromises :
   - Impact financier estimé :
   - Impact réglementaire :

4. ACTIONS DE CONTAINMENT
   (Liste avec horodatage)

5. CAUSE RACINE
   (Root Cause Analysis)

6. RECOMMANDATIONS
   Court terme (< 1 semaine) :
   Moyen terme (< 1 mois) :
   Long terme (< 6 mois) :

7. NOTIFICATIONS
   - CNIL : Oui/Non — Justification
   - Personnes concernées : Oui/Non — Justification
   - Direction : Date et heure
   - Assurance cyber : Oui/Non

8. LEÇONS APPRISES
   Ce qui a bien fonctionné :
   Ce qui doit être amélioré :
   Actions à planifier :
═══════════════════════════════════════════════════
```

### Livrable
Rapport d'incident complet suivant le template ci-dessus.

---

# LAB 6 — Évaluation de Conformité RGPD d'une Architecture Cloud
## Séance 5 | Durée : 45 min | Difficulté : ★★★

### Objectif
Réaliser une évaluation de conformité RGPD sur une architecture Cloud réelle.

### Étape 1 : Cartographier les flux de données

**Template de cartographie :**
```
Pour chaque service Cloud utilisé, documenter :

┌────────────────────────────────────────────────────────────┐
│ Service : ________________________                          │
│ Provider : ________________________                         │
│ Localisation des données : ________________________         │
│ Type de données traitées : □ PII  □ Sensibles  □ Internes │
│                                                             │
│ Flux de données :                                           │
│ Source → [Ce service] → Destination                         │
│                                                             │
│ Base légale du traitement : ________________________        │
│ DPA signé : □ Oui  □ Non  □ N/A                           │
│ Sous-traitants ultérieurs identifiés : □ Oui  □ Non       │
│                                                             │
│ Mesures de sécurité :                                       │
│ □ Chiffrement en transit    □ Chiffrement au repos          │
│ □ Contrôle d'accès          □ Logging/Audit                │
│ □ Backup                    □ DLP                          │
│                                                             │
│ Transfert hors UE : □ Oui  □ Non                           │
│ Si oui, base légale : □ CCT  □ Adéquation  □ BCR  □ Autre│
│                                                             │
│ Conformité RGPD : □ Conforme  □ Partiellement  □ Non      │
│ Actions correctives : ________________________              │
└────────────────────────────────────────────────────────────┘
```

### Étape 2 : Analyse d'Impact (AIPD simplifiée)

**Template AIPD :**
```
1. DESCRIPTION DU TRAITEMENT
   Finalité : 
   Données traitées :
   Personnes concernées :
   Durée de conservation :
   Destinataires :

2. NÉCESSITÉ ET PROPORTIONNALITÉ
   Le traitement est-il nécessaire ? Justification :
   Les données collectées sont-elles minimales ? 
   La durée de conservation est-elle justifiée ?

3. RISQUES POUR LES DROITS ET LIBERTÉS
   ┌─────────────────────┬──────────┬─────────┬─────────┐
   │ Risque              │ Gravité  │ Vraisem.│ Niveau  │
   ├─────────────────────┼──────────┼─────────┼─────────┤
   │ Accès non autorisé  │ H/M/L    │ H/M/L   │ H/M/L   │
   │ Modification        │ H/M/L    │ H/M/L   │ H/M/L   │
   │ Disparition         │ H/M/L    │ H/M/L   │ H/M/L   │
   │ Transfert hors UE   │ H/M/L    │ H/M/L   │ H/M/L   │
   └─────────────────────┴──────────┴─────────┴─────────┘

4. MESURES DE MITIGATION
   Pour chaque risque, quelle mesure technique/organisationnelle ?

5. CONCLUSION
   Le traitement est-il acceptable ? Risques résiduels ?
```

### Livrable
1. Cartographie des flux pour au moins 5 services
2. AIPD simplifiée pour le traitement le plus risqué
3. Plan d'action avec 5 recommandations prioritaires

---

# GRILLE DE NOTATION DES LABS

| Critère | Pondération | Description |
|---------|-------------|-------------|
| Complétude | 30% | Toutes les étapes ont été réalisées |
| Qualité technique | 30% | Les analyses sont correctes et pertinentes |
| Remédiation | 20% | Les corrections proposées sont applicables et efficaces |
| Présentation | 10% | Rapport clair, structuré, professionnel |
| Réflexion personnelle | 10% | Lien avec le contexte professionnel de l'étudiant |
