#!/bin/bash
# ═══════════════════════════════════════════════════════════
# LAB SÉANCE 4 — Commandes pas-à-pas pour les étudiants
# Copier-coller chaque bloc dans le terminal
# ═══════════════════════════════════════════════════════════

echo "╔══════════════════════════════════════════════╗"
echo "║  LAB 4 — Sécurité DevSecOps                 ║"
echo "╚══════════════════════════════════════════════╝"

# ═══ EXERCICE 1 : Scanner un Dockerfile vulnérable ═══
echo ""
echo "══ EXERCICE 1 : Scanner le Dockerfile vulnérable ══"
echo ""

# 1a. Lint avec Hadolint
echo "--- 1a. Hadolint (lint Dockerfile) ---"
echo "Commande : hadolint Seance_4_Dockerfile_vulnerable"
echo ""

# 1b. Scanner avec Trivy
echo "--- 1b. Trivy (scanner de config) ---"
echo "Commande : trivy config Seance_4_Dockerfile_vulnerable"
echo ""

# 1c. Scanner les secrets avec Gitleaks (si c'est un repo)
echo "--- 1c. Gitleaks (détection de secrets) ---"
echo "Commande : gitleaks detect --source . --verbose"
echo ""

# ═══ EXERCICE 2 : Construire et scanner une image ═══
echo "══ EXERCICE 2 : Build et scan d'image Docker ══"
echo ""

echo "--- 2a. Build l'image vulnérable ---"
echo "Commande : docker build -f Seance_4_Dockerfile_vulnerable -t lab-vuln:latest ."
echo ""

echo "--- 2b. Scanner l'image avec Trivy ---"
echo "Commande : trivy image --severity HIGH,CRITICAL lab-vuln:latest"
echo ""

echo "--- 2c. Comparer avec l'image sécurisée ---"
echo "Commande : docker build -f Seance_4_Dockerfile_secure -t lab-secure:latest ."
echo "Commande : trivy image --severity HIGH,CRITICAL lab-secure:latest"
echo ""

echo "--- 2d. Comparer les tailles ---"
echo "Commande : docker images | grep lab-"
echo ""

# ═══ EXERCICE 3 : Scanner du Terraform ═══
echo "══ EXERCICE 3 : Scanner le Terraform vulnérable ══"
echo ""

echo "--- 3a. Checkov ---"
echo "Commande : checkov -d Seance_4_terraform_vulnerable/ --framework terraform --compact"
echo ""

echo "--- 3b. Compter les findings ---"
echo "Commande : checkov -d Seance_4_terraform_vulnerable/ --framework terraform -o json | python3 -c \"import sys,json; d=json.load(sys.stdin); print(f'Passed: {d[0][\\\"summary\\\"][\\\"passed\\\"]}, Failed: {d[0][\\\"summary\\\"][\\\"failed\\\"]}')\" "
echo ""

# ═══ EXERCICE 4 : Générer un SBOM ═══
echo "══ EXERCICE 4 : Générer un SBOM ══"
echo ""

echo "--- 4a. SBOM d'une image ---"
echo "Commande : trivy image --format cyclonedx -o sbom.json lab-vuln:latest"
echo ""

echo "--- 4b. Voir le contenu ---"
echo "Commande : python3 -c \"import json; d=json.load(open('sbom.json')); print(f'Composants: {len(d.get(\\\"components\\\", []))}'); [print(f'  - {c[\\\"name\\\"]}:{c.get(\\\"version\\\",\\\"?\\\")}') for c in d.get('components',[])[:10]]\""
echo ""

echo "╔══════════════════════════════════════════════╗"
echo "║  ✅ Toutes les commandes sont listées        ║"
echo "║  Exécutez-les une par une dans le terminal   ║"
echo "╚══════════════════════════════════════════════╝"
