#!/bin/bash
# ═══════════════════════════════════════════════════
# MASSI Cloud Security Labs — Setup Script
# Installe tous les outils nécessaires pour les labs
# Fonctionne dans GitHub Codespaces ou Ubuntu 22.04
# ═══════════════════════════════════════════════════

set -e
echo "╔══════════════════════════════════════════════╗"
echo "║  MASSI Cloud Security Labs — Installation    ║"
echo "╚══════════════════════════════════════════════╝"

# ── Trivy (scanner de vulnérabilités) ──
echo "[1/7] Installing Trivy..."
sudo apt-get install -y wget apt-transport-https gnupg lsb-release > /dev/null 2>&1
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key | sudo gpg --dearmor -o /usr/share/keyrings/trivy.gpg 2>/dev/null
echo "deb [signed-by=/usr/share/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb $(lsb_release -sc) main" | sudo tee /etc/apt/sources.list.d/trivy.list > /dev/null
sudo apt-get update -qq && sudo apt-get install -y trivy > /dev/null 2>&1
echo "  ✅ Trivy $(trivy --version 2>/dev/null | head -1)"

# ── Checkov (IaC scanner) ──
echo "[2/7] Installing Checkov..."
pip install checkov --quiet 2>/dev/null
echo "  ✅ Checkov installed"

# ── Semgrep (SAST) ──
echo "[3/7] Installing Semgrep..."
pip install semgrep --quiet 2>/dev/null
echo "  ✅ Semgrep installed"

# ── Gitleaks (secret scanner) ──
echo "[4/7] Installing Gitleaks..."
GITLEAKS_VERSION="8.18.4"
wget -q "https://github.com/gitleaks/gitleaks/releases/download/v${GITLEAKS_VERSION}/gitleaks_${GITLEAKS_VERSION}_linux_x64.tar.gz" -O /tmp/gitleaks.tar.gz
sudo tar -xzf /tmp/gitleaks.tar.gz -C /usr/local/bin gitleaks 2>/dev/null
rm /tmp/gitleaks.tar.gz
echo "  ✅ Gitleaks $(gitleaks version 2>/dev/null)"

# ── Hadolint (Dockerfile linter) ──
echo "[5/7] Installing Hadolint..."
wget -q "https://github.com/hadolint/hadolint/releases/latest/download/hadolint-Linux-x86_64" -O /tmp/hadolint
sudo mv /tmp/hadolint /usr/local/bin/hadolint && sudo chmod +x /usr/local/bin/hadolint
echo "  ✅ Hadolint installed"

# ── Python security tools ──
echo "[6/7] Installing Python security tools..."
pip install bandit safety pip-audit --quiet 2>/dev/null
echo "  ✅ Bandit, Safety, pip-audit installed"

# ── Prowler (AWS security scanner) ──
echo "[7/7] Installing Prowler..."
pip install prowler --quiet 2>/dev/null
echo "  ✅ Prowler installed"

echo ""
echo "╔══════════════════════════════════════════════╗"
echo "║  ✅ Installation terminée !                  ║"
echo "║                                              ║"
echo "║  Outils disponibles :                        ║"
echo "║  • trivy      — Scanner de vulnérabilités    ║"
echo "║  • checkov    — Scanner IaC (Terraform)      ║"
echo "║  • semgrep    — SAST (analyse statique)      ║"
echo "║  • gitleaks   — Détection de secrets         ║"
echo "║  • hadolint   — Linter Dockerfile            ║"
echo "║  • bandit     — Sécurité Python              ║"
echo "║  • prowler    — Audit sécurité AWS           ║"
echo "║  • docker     — Conteneurs                   ║"
echo "║  • terraform  — Infrastructure as Code       ║"
echo "║  • aws        — AWS CLI                      ║"
echo "╚══════════════════════════════════════════════╝"
