# Lab 04 — Sécurité DevSecOps : Docker, Terraform, CI/CD

## Objectif
Scanner des artefacts vulnérables avec des outils DevSecOps professionnels.

---

## Exercice 1 — Dockerfile vulnérable (15 min)

### 1a. Linter le Dockerfile
```bash
hadolint docker/Dockerfile.vulnerable
```
> Combien de warnings ? Lesquels sont critiques ?

### 1b. Scanner la configuration
```bash
trivy config docker/Dockerfile.vulnerable
```
> Quelles misconfigurations sont détectées ?

### 1c. Construire et scanner l'image
```bash
cd docker
docker build -f Dockerfile.vulnerable -t lab-vuln:latest .
trivy image --severity HIGH,CRITICAL lab-vuln:latest
```
> Combien de vulnérabilités HIGH/CRITICAL ?

### 1d. Comparer avec l'image sécurisée
```bash
docker build -f Dockerfile.secure -t lab-secure:latest .
trivy image --severity HIGH,CRITICAL lab-secure:latest
docker images | grep lab-
```
> Quelle différence de taille ? De vulnérabilités ?

### Livrable exercice 1
Listez les 10 failles du Dockerfile.vulnerable :

| # | Faille | Sévérité | Correction |
|---|--------|----------|------------|
| 1 | | | |
| 2 | | | |
| ... | | | |

---

## Exercice 2 — Terraform vulnérable (10 min)

### 2a. Scanner avec Checkov
```bash
checkov -d terraform/ --framework terraform --compact
```
> Combien de checks passed/failed ?

### 2b. Analyser les findings
```bash
checkov -d terraform/ --framework terraform
```
> Pour chaque FAILED, notez la ressource et le check ID.

### Livrable exercice 2
Pour chaque ressource Terraform, les findings :

| Ressource | Check ID | Description | Correction |
|-----------|----------|-------------|------------|
| aws_s3_bucket.data | | | |
| aws_security_group.web | | | |
| aws_instance.web | | | |
| aws_db_instance.main | | | |
| aws_iam_policy.developer | | | |

---

## Exercice 3 — Pipeline CI/CD vulnérable (5 min)

Analysez le workflow GitHub Actions dans `pipeline/workflow-vulnerable.yml`.
Identifiez tous les risques de sécurité.

---

## Exercice Bonus — Générer un SBOM

```bash
cd docker
trivy image --format cyclonedx -o sbom.json lab-vuln:latest
cat sbom.json | python3 -c "
import sys, json
d = json.load(sys.stdin)
comps = d.get('components', [])
print(f'Total composants: {len(comps)}')
for c in comps[:15]:
    print(f'  {c[\"name\"]}:{c.get(\"version\",\"?\")}')" 
```
