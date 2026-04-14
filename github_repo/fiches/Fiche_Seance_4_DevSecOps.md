# FICHE ÉTUDIANT — SÉANCE 4
## Sécurité DevSecOps et CI/CD

**Nom :** _______________________ **Date :** _______________

---

### 1. EXERCICE : DOCKERFILE VULNÉRABLE

**Analysez ce Dockerfile et listez les failles :**
```dockerfile
FROM ubuntu:latest
RUN apt-get update && apt-get install -y python3 python3-pip curl wget vim nano
ENV DATABASE_PASSWORD=SuperSecret123!
ENV AWS_ACCESS_KEY_ID=AKIAIOSFODNN7EXAMPLE
ENV AWS_SECRET_ACCESS_KEY=wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
COPY . /app
WORKDIR /app
RUN pip3 install flask requests
EXPOSE 22 80 443 3306 8080
CMD ["python3", "app.py"]
```

| # | Faille | Sévérité (C/H/M) | Correction |
|:-:|--------|:-:|------------|
| 1 | | | |
| 2 | | | |
| 3 | | | |
| 4 | | | |
| 5 | | | |
| 6 | | | |
| 7 | | | |
| 8 | | | |
| 9 | | | |
| 10 | | | |

---

### 2. EXERCICE : PIPELINE CI/CD VULNÉRABLE

**7 risques à identifier :**

| # | Ligne | Risque | Impact | Correction |
|:-:|-------|--------|--------|------------|
| 1 | `pull_request_target` | | | |
| 2 | `permissions: write-all` | | | |
| 3 | `@main` (tag mutable) | | | |
| 4 | `head.sha` checkout | | | |
| 5 | `${{ ... }}` dans echo | | | |
| 6 | `@v2` (non pinné) | | | |
| 7 | `AWS_ACCESS_KEY_ID` | | | |

---

### 3. SUPPLY CHAIN — CONCEPTS CLÉS

| Concept | Définition | Pourquoi c'est important |
|---------|-----------|------------------------|
| SBOM | | |
| SLSA | | |
| Sigstore/Cosign | | |

---

### 4. RÉSULTATS DU LAB (si environnement technique)

**Trivy scan — image vulnérable :**
- Vulnérabilités CRITICAL : ____
- Vulnérabilités HIGH : ____
- Taille de l'image : ____

**Trivy scan — image sécurisée :**
- Vulnérabilités CRITICAL : ____
- Vulnérabilités HIGH : ____
- Taille de l'image : ____

**Checkov — Terraform :**
- Checks passed : ____
- Checks failed : ____

---

### 5. CE QUE JE RETIENS

________________________________________________________________
________________________________________________________________
________________________________________________________________
