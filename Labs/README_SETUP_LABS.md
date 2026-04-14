# GUIDE PRATIQUE — MISE EN PLACE DES LABS
## Sécurité des SI et Cloud Computing | Master 1 MASSI

---

# STRATÉGIE GÉNÉRALE

## Le principe : ZÉRO temps perdu en installation

Les étudiants sont des professionnels. Ils ont 30 min de lab par séance.
Chaque minute perdue en installation est une minute d'apprentissage en moins.

**Règle d'or :** L'environnement doit être prêt AVANT que les étudiants arrivent.

---

# OPTION A — GITHUB CODESPACES (la plus simple, recommandée)

## Pourquoi ?
- RIEN à installer sur les machines des étudiants
- Un navigateur web suffit
- Environnement identique pour tous
- Gratuit : 60h/mois pour les comptes éducation
- Tous les outils pré-installés dans un conteneur

## Comment ?

### 1. Créer un repo GitHub pour le cours
```
github.com/votre-username/massi-cloud-security-labs
```

### 2. Ajouter un fichier .devcontainer/devcontainer.json
(Voir le fichier fourni ci-dessous)

### 3. Les étudiants font :
1. Aller sur le repo GitHub
2. Cliquer "Code" → "Codespaces" → "Create codespace"
3. Attendre 2 min → environnement complet prêt
4. Terminal avec tous les outils disponibles

### Prérequis étudiants :
- Un compte GitHub (gratuit)
- Un navigateur web
- C'est TOUT

---

# OPTION B — MACHINE VIRTUELLE PRÉ-CONFIGURÉE (backup robuste)

## Pourquoi ?
- Fonctionne hors-ligne (important si Internet instable)
- Contrôle total sur l'environnement
- Les étudiants gardent la VM après le cours

## Comment ?

### 1. Préparer une VM avec VirtualBox ou VMware
- Base : Ubuntu 22.04 LTS Desktop
- RAM : 4 Go minimum
- Disque : 30 Go

### 2. Pré-installer tous les outils (script fourni ci-dessous)

### 3. Exporter en .ova et distribuer
- Via clé USB (le plus fiable)
- Via lien de téléchargement (Google Drive, OneDrive)

### Prérequis étudiants :
- VirtualBox installé (gratuit)
- 8 Go de RAM minimum sur leur machine
- Le fichier .ova (3-5 Go)

---

# OPTION C — AWS FREE TIER (pour les labs Cloud avancés)

## Pourquoi ?
- Environnement Cloud RÉEL
- Gratuit pendant 12 mois
- Indispensable pour les labs AWS spécifiques (Prowler, IAM)

## Comment ?

### 1. Chaque étudiant crée un compte AWS Free Tier
- Nécessite une carte bancaire (pré-payée acceptée)
- Limite à $0 avec les alertes budget

### 2. Créer des alertes budget IMMÉDIATEMENT
```bash
# Les étudiants font ceci en PREMIER
aws budgets create-budget --account-id $(aws sts get-caller-identity --query Account --output text) \
  --budget '{"BudgetName":"FreeTierAlert","BudgetLimit":{"Amount":"1","Unit":"USD"},"TimeUnit":"MONTHLY","BudgetType":"COST"}' \
  --notifications-with-subscribers '[{"Notification":{"NotificationType":"ACTUAL","ComparisonOperator":"GREATER_THAN","Threshold":80},"Subscribers":[{"SubscriptionType":"EMAIL","Address":"VOTRE_EMAIL"}]}]'
```

### 3. Utiliser UNIQUEMENT les services Free Tier
- EC2 t2.micro (750h/mois)
- S3 (5 Go)
- CloudTrail (1 trail gratuit)
- IAM (toujours gratuit)

### ⚠️ ATTENTION
- Certains étudiants n'auront pas de carte bancaire → Option A ou B en backup
- Toujours superviser les activités AWS pour éviter les coûts
- Fournir un guide de nettoyage en fin de lab

---

# PLANNING DES LABS PAR SÉANCE

## Séance 1 — Analyse d'incident (PAS de lab technique)
**Outil nécessaire :** Rien — c'est un exercice sur papier/tableau blanc
**Format :** Travail en groupe, discussion, présentation
**Difficulté de mise en place : ★☆☆☆☆**

## Séance 2 — Audit IAM
**Outil nécessaire :** AWS Free Tier OU exercice papier
**Format :** Analyse de politiques IAM (JSON fourni), design sur tableau
**Alternative sans AWS :** Fournir les JSON, les étudiants analysent sur papier
**Difficulté : ★★☆☆☆**

## Séance 3 — Misconfiguration Hunting
**Outil nécessaire :** Prowler sur AWS Free Tier OU exercice papier
**Format :** Scanner avec Prowler OU analyser une configuration fournie
**Alternative sans AWS :** Fournir un rapport Prowler pré-généré à analyser
**Difficulté : ★★★☆☆**

## Séance 4 — Scanner Docker + Pipeline
**Outil nécessaire :** Docker + Trivy + Checkov (GitHub Codespaces idéal)
**Format :** Scanner un Dockerfile, un pipeline GitHub Actions
**C'est LE lab qui nécessite le plus d'outils → Codespaces recommandé
**Difficulté : ★★★★☆**

## Séance 5 — Évaluation RGPD
**Outil nécessaire :** Rien — exercice d'analyse
**Format :** Étude de cas sur papier, travail en groupe
**Difficulté : ★☆☆☆☆**

## Séance 6 — Simulation d'incident
**Outil nécessaire :** Rien — analyse de logs fournis
**Format :** Logs CloudTrail fournis (JSON), analyse + réponse
**Alternative avancée :** CloudGoat sur AWS (si le temps)
**Difficulté : ★★☆☆☆**

## Séance 7 — Projet final
**Outil nécessaire :** PowerPoint/Google Slides
**Format :** Présentations de groupe
**Difficulté : ★☆☆☆☆**

---

# RÉSUMÉ : CE QUI NÉCESSITE QUOI

| Lab | Papier/Tableau | Codespaces | AWS Free Tier |
|-----|:-:|:-:|:-:|
| Séance 1 — Incident | ✅ suffisant | — | — |
| Séance 2 — IAM | ✅ possible | — | ✅ idéal |
| Séance 3 — Misconfig | ✅ avec rapport | ✅ Prowler | ✅ idéal |
| Séance 4 — Docker/CI | ❌ | ✅ NÉCESSAIRE | — |
| Séance 5 — RGPD | ✅ suffisant | — | — |
| Séance 6 — IR | ✅ suffisant | — | ✅ bonus |
| Séance 7 — Projet | ✅ suffisant | — | — |

**Conclusion :** Seule la séance 4 nécessite absolument un environnement technique.
Les autres peuvent fonctionner en mode "papier" avec des données pré-fournies.
