# SÉANCE 1 — Fondamentaux et Paysage Actuel de la Sécurité Cloud
## Durée : 3h | Master 1 MASSI

---

# PARTIE 1 — Évolution du Cloud Computing (45 min)

## 1.1 — Du Data Center traditionnel au Cloud moderne

### Slide 1 : Introduction et objectifs de la séance
**Objectifs pédagogiques :**
- Comprendre l'évolution des modèles Cloud et leurs implications sécuritaires
- Maîtriser le modèle de responsabilité partagée
- Cartographier le paysage des menaces Cloud actuelles
- Connaître les cadres de référence applicables

### Slide 2 : Chronologie de l'évolution
```
2006 — AWS lance EC2 (IaaS)
2008 — Google App Engine (PaaS)
2010 — Explosion du SaaS (Salesforce, Office 365)
2014 — Docker popularise les conteneurs
2015 — Kubernetes v1.0
2017 — AWS Lambda généralisé (Serverless)
2020 — Multi-cloud devient la norme
2022 — Edge Computing et Cloud distribué
2024 — IA-as-a-Service et Cloud souverain
2025-2026 — Confidential Computing, AI-native Cloud, Platform Engineering
```

### Slide 3 : Les modèles de service Cloud
| Modèle | Vous gérez | Le provider gère | Exemples |
|--------|-----------|-------------------|----------|
| **On-Premise** | Tout | Rien | Votre datacenter |
| **IaaS** | OS, Apps, Data | Hardware, Réseau, Virtualisation | AWS EC2, Azure VM, GCP Compute |
| **PaaS** | Apps, Data | OS, Runtime, Middleware | Heroku, Azure App Service, Cloud Run |
| **SaaS** | Data (partiellement) | Tout le reste | Office 365, Salesforce, Slack |
| **FaaS/Serverless** | Code, Data | Tout le reste | Lambda, Azure Functions, Cloud Functions |

### Slide 4 : Les modèles de déploiement
- **Cloud Public** : ressources partagées, multi-tenant (AWS, Azure, GCP)
- **Cloud Privé** : infrastructure dédiée (OpenStack, VMware Cloud)
- **Cloud Hybride** : combinaison public + privé (Azure Arc, AWS Outposts)
- **Multi-Cloud** : plusieurs providers publics simultanément
- **Edge Cloud** : compute distribué en périphérie (AWS Wavelength, Azure Edge Zones)
- **Cloud Souverain** : données et traitements localisés (OVHcloud, Scaleway, S3NS)

### Slide 5 : Tendances architecturales actuelles
- **Cloud-Native** : microservices, conteneurs, orchestration, service mesh
- **Serverless-First** : réduction de la surface d'attaque infra
- **Platform Engineering** : Internal Developer Platforms (IDP) avec guardrails sécurité intégrés
- **FinOps + SecOps convergence** : coût et sécurité comme contraintes de design
- **AI-Native Cloud** : GPU-as-a-Service, MLOps, LLMOps

**Point de discussion avec la classe :**
> "Dans vos organisations respectives, quel modèle de Cloud utilisez-vous ? Quels défis sécuritaires rencontrez-vous ?"

---

## 1.2 — Le Modèle de Responsabilité Partagée (30 min)

### Slide 6 : Principe fondamental
> "La sécurité **du** Cloud est la responsabilité du provider. La sécurité **dans** le Cloud est la responsabilité du client."

### Slide 7 : Matrice de responsabilité détaillée

| Couche | IaaS | PaaS | SaaS |
|--------|------|------|------|
| Données & classification | **Client** | **Client** | **Client** |
| Identités & accès | **Client** | **Client** | **Partagé** |
| Applications | **Client** | **Client** | Provider |
| Contrôles réseau | **Client** | **Partagé** | Provider |
| Système d'exploitation | **Client** | Provider | Provider |
| Infrastructure physique | Provider | Provider | Provider |

### Slide 8 : Les zones grises dangereuses
**Cas concrets où la confusion coûte cher :**
1. **S3 Buckets publics** — Le client pense que AWS sécurise le stockage → Non, la configuration d'accès est côté client
2. **Patching des conteneurs** — Le provider gère l'hôte Kubernetes, mais les images conteneurs sont la responsabilité du client
3. **Chiffrement par défaut** — Certains services ne chiffrent PAS par défaut → c'est au client d'activer
4. **Logs et monitoring** — Le provider fournit les outils, le client doit les configurer et les exploiter
5. **Backups** — "Le Cloud" ne signifie pas "sauvegardé automatiquement"

### Slide 9 : Responsabilité partagée par provider
- **AWS** : "Security OF the cloud vs Security IN the cloud"
- **Azure** : Modèle à 4 niveaux (Always customer / Shared / Transitional / Always Microsoft)
- **GCP** : "Shared fate" — Google se positionne comme co-responsable (évolution récente)

**Point clé pour professionnels :**
> Le modèle de responsabilité partagée doit être traduit en **clauses contractuelles** et en **matrice RACI** interne à l'organisation.

---

# PARTIE 2 — Panorama des Menaces Cloud 2025-2026 (45 min)

## 1.3 — Menaces et vecteurs d'attaque

### Slide 10 : OWASP Cloud-Native Application Security Top 10
1. **Insecure cloud, container or orchestration configuration**
2. **Injection flaws** (SQL, NoSQL, OS Command, SSRF)
3. **Improper authentication & authorization**
4. **CI/CD pipeline & software supply chain flaws**
5. **Insecure secrets storage**
6. **Over-permissive or insecure network policies**
7. **Using components with known vulnerabilities**
8. **Improper assets management**
9. **Inadequate compute resource quota limits**
10. **Ineffective logging & monitoring**

### Slide 11 : CSA (Cloud Security Alliance) — Top Threats 2024-2025
1. Misconfiguration et contrôle de changement inadéquat
2. Gestion des identités et des accès (IAM) insuffisante
3. Interfaces et APIs non sécurisées
4. Stratégie Cloud insuffisante
5. Third-party / Supply chain risks
6. Fuite de données / Data breach
7. Vulnérabilités du système
8. Divulgation accidentelle de données Cloud
9. Mauvaise configuration et exploitation du serverless/conteneurs
10. Crime organisé / APT ciblant le Cloud
11. Exfiltration de données via le stockage Cloud

### Slide 12 : MITRE ATT&CK Cloud Matrix — Tactiques principales
```
Reconnaissance → Initial Access → Execution → Persistence → 
Privilege Escalation → Defense Evasion → Credential Access → 
Discovery → Lateral Movement → Collection → Exfiltration → Impact
```

**Techniques spécifiques au Cloud :**
- **Initial Access** : Phishing pour credentials Cloud, exploitation de services exposés, token vol
- **Persistence** : Création de backdoor IAM, Lambda functions malveillantes
- **Privilege Escalation** : IAM policy exploitation, assume role abuse
- **Defense Evasion** : Désactivation de CloudTrail, modification des logs
- **Exfiltration** : Copie de snapshots EBS vers un compte externe, S3 bucket replication

### Slide 13 : Incidents majeurs récents — Études de cas
| Incident | Année | Cause racine | Impact |
|----------|-------|-------------|--------|
| Capital One | 2019 | SSRF + IAM role trop permissif | 106M de comptes exposés |
| SolarWinds/Cloud | 2020 | Supply chain → accès aux tenants Cloud | Milliers d'organisations |
| Codecov | 2021 | CI/CD compromise → exfiltration de secrets | Chaîne d'approvisionnement |
| LastPass | 2022-2023 | Compromission DevOps → accès Cloud backup | Vaults chiffrés volés |
| Microsoft Storm-0558 | 2023 | Vol de clé de signature → accès emails Cloud | Agences gouvernementales US |
| Snowflake breaches | 2024 | Credentials volés, pas de MFA obligatoire | 165+ organisations (Ticketmaster, AT&T) |
| AWS S3 misconfigs | 2024-2025 | Buckets publics, IAM trop permissifs | Données exposées en continu |
| TrueConf zero-day (CVE-2026-3502) | 2026 | Supply chain — mise à jour piégée via serveur on-premise compromis par des hackers chinois | Dizaines d'entités gouvernementales d'Asie du Sud-Est infectées |
| Qilin ransomware — Die Linke | 2026 | Intrusion réseau + double extorsion par groupe russophone | Données internes du parti politique allemand volées, menace de fuite |
| Qilin ransomware — Nan Liu Enterprises | 2026 | Ransomware-as-a-Service, double extorsion | Fabricant taïwanais compromis, données exfiltrées |

### Slide 14 : Vecteurs d'attaque émergents (2025-2026)
- **AI/LLM exploitation** : prompt injection pour exfiltrer des données via des AI agents
- **Supply chain Cloud** : compromission de modules Terraform, GitHub Actions malveillantes
- **Identity-first attacks** : vol de tokens OAuth, session hijacking Cloud
- **Cross-tenant attacks** : exploitation de vulnérabilités d'isolation dans les services managés
- **API abuse** : exploitation massive d'APIs Cloud mal configurées
- **Cryptojacking serverless** : exploitation de fonctions Lambda/Cloud Functions pour le minage

---

# PARTIE 3 — Cadres de Référence et Normes (30 min)

## 1.4 — Standards et frameworks

### Slide 15 : Vue d'ensemble des cadres
```
                    ┌─────────────────────────────────┐
                    │       CADRES STRATÉGIQUES        │
                    │  NIST CSF  |  ISO 27001/27002    │
                    └──────────────┬──────────────────┘
                                   │
                    ┌──────────────▼──────────────────┐
                    │     CADRES SPÉCIFIQUES CLOUD     │
                    │ ISO 27017 | ISO 27018 | CSA CCM  │
                    │ NIST SP 800-144 | CIS Benchmarks │
                    └──────────────┬──────────────────┘
                                   │
                    ┌──────────────▼──────────────────┐
                    │     CADRES RÉGLEMENTAIRES        │
                    │  RGPD | SecNumCloud | EUCS       │
                    │  NIS2 | DORA | PCI DSS           │
                    └─────────────────────────────────┘
```

### Slide 16 : ISO 27017 — Contrôles de sécurité pour les services Cloud
- Extension de ISO 27002 pour le Cloud
- 7 contrôles supplémentaires spécifiques :
  - Rôles et responsabilités partagées
  - Suppression/retour des actifs en fin de contrat
  - Protection et séparation des environnements virtuels
  - Configuration des machines virtuelles
  - Sécurité des opérations administratives
  - Monitoring des services Cloud
  - Alignement de la gestion de la sécurité entre client et provider

### Slide 17 : ISO 27018 — Protection des données personnelles dans le Cloud
- Code de bonnes pratiques pour la protection des PII (Personally Identifiable Information)
- Obligations spécifiques :
  - Consentement pour le traitement des données
  - Transparence sur la localisation des données
  - Notification en cas de breach
  - Politique de sous-traitance
  - Restitution et suppression des données

### Slide 18 : CSA Cloud Controls Matrix (CCM)
- 197 contrôles organisés en 17 domaines
- Mapping avec ISO 27001, NIST, PCI DSS, RGPD
- Domaines clés :
  - Application & Interface Security (AIS)
  - Audit Assurance & Compliance (AAC)
  - Data Security & Privacy (DSP)
  - Identity & Access Management (IAM)
  - Infrastructure & Virtualization Security (IVS)
  - Threat & Vulnerability Management (TVM)

### Slide 19 : NIST SP 800-144 — Guidelines on Security and Privacy in Cloud Computing
- Recommandations principales :
  - Planifier soigneusement la gouvernance et la sécurité avant d'adopter le Cloud
  - Comprendre les environnements Cloud public et les risques associés
  - S'assurer que les solutions Cloud respectent les exigences organisationnelles
  - Maintenir la responsabilité (accountability) sur la confidentialité et la sécurité

### Slide 20 : CIS Benchmarks pour le Cloud
- Guides de configuration sécurisée spécifiques par provider :
  - CIS AWS Foundations Benchmark
  - CIS Azure Foundations Benchmark
  - CIS GCP Foundations Benchmark
  - CIS Kubernetes Benchmark
- Niveaux de sécurité : Level 1 (basique) et Level 2 (renforcé)
- Automatisables via des outils : Prowler, ScoutSuite, CloudSploit

---

# PARTIE 4 — Atelier Pratique (30 min)

## Atelier : Analyse d'un incident Cloud réel

### Contexte de l'exercice
**Scénario : Incident "CloudBreak Corp" (fictif basé sur des cas réels)**

Vous êtes consultant sécurité appelé par CloudBreak Corp après un incident. 
L'entreprise utilise AWS pour ses workloads principaux.

**Chronologie fournie :**
```
Jour 1, 09:00 — Un développeur push un code contenant des AWS Access Keys sur GitHub (repo public)
Jour 1, 09:15 — Bot automatisé détecte les clés et les exploite
Jour 1, 09:16 — Création de 20 instances EC2 p3.16xlarge (GPU) dans 4 régions
Jour 1, 09:20 — Création d'un nouvel utilisateur IAM "admin-backup" avec AdministratorAccess
Jour 1, 09:25 — Désactivation de CloudTrail dans 3 régions
Jour 1, 11:00 — Alerte billing AWS : dépense anormale détectée
Jour 1, 14:00 — L'équipe IT investigue et découvre les instances de minage
Jour 2, 09:00 — Découverte que des données S3 ont aussi été copiées
```

### Questions pour les groupes (15 min de travail, 15 min de restitution)

**Groupe 1 — Analyse de l'incident :**
1. Identifiez chaque étape de l'attaque selon le framework MITRE ATT&CK
2. Quelle est la cause racine ?
3. Quels éléments du modèle de responsabilité partagée sont en jeu ?

**Groupe 2 — Réponse immédiate :**
1. Quelles sont les 5 premières actions à mener immédiatement ?
2. Comment préserver les preuves pour une investigation forensique ?
3. Qui doit être notifié (interne et externe) ?

**Groupe 3 — Prévention :**
1. Quels contrôles auraient empêché chaque étape de l'attaque ?
2. Quels outils et processus recommandez-vous ?
3. Mappez vos recommandations sur un cadre de référence (ISO 27017 ou CSA CCM)

### Corrigé attendu (points clés)

**Cause racine :** Secret leaking (credentials dans le code source)

**Mapping MITRE ATT&CK :**
- Initial Access → Valid Accounts (T1078)
- Execution → Cloud API exploitation
- Persistence → Create Account (T1136)
- Defense Evasion → Impair Defenses: Disable Cloud Logs (T1562.008)
- Impact → Resource Hijacking - Cryptomining (T1496)

**Actions immédiates :**
1. Révoquer TOUTES les clés d'accès du compte compromis
2. Supprimer l'utilisateur IAM backdoor
3. Terminer les instances EC2 non autorisées
4. Réactiver CloudTrail dans toutes les régions
5. Auditer tous les changements IAM des dernières 48h

**Contrôles préventifs :**
- Pre-commit hooks pour scanner les secrets (git-secrets, truffleHog)
- AWS Access Keys → utiliser des rôles IAM, pas des clés statiques
- MFA obligatoire sur tous les comptes IAM
- Service Control Policies (SCP) pour limiter les régions et types d'instances
- Alertes CloudWatch sur la création d'utilisateurs IAM
- Budget alerts avec actions automatiques

---

# Ressources pour aller plus loin

- **MITRE ATT&CK Cloud Matrix** : https://attack.mitre.org/matrices/enterprise/cloud/
- **CSA Cloud Controls Matrix** : https://cloudsecurityalliance.org/research/cloud-controls-matrix
- **OWASP Cloud-Native Security** : https://owasp.org/www-project-cloud-native-application-security-top-10/
- **NIST SP 800-144** : Guidelines on Security and Privacy in Public Cloud Computing
- **CIS Benchmarks** : https://www.cisecurity.org/cis-benchmarks

---

# Devoir pour la prochaine séance
- Lire le rapport CSA "Top Threats to Cloud Computing 2024"
- Identifier dans votre organisation 3 risques Cloud prioritaires et les mapper sur le CSA CCM
- Préparer une question ou un cas pratique issu de votre expérience professionnelle
