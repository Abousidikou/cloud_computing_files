# SÉANCE 2 — Gestion des Identités, des Accès et Zero Trust
## Durée : 3h | Master 1 MASSI

---

# PARTIE 1 — IAM Cloud Avancé (45 min)

## 2.1 — Identity and Access Management dans le Cloud

### Slide 1 : Rappel et objectifs
**Objectifs pédagogiques :**
- Maîtriser les concepts avancés d'IAM Cloud (politiques, rôles, fédération)
- Comprendre et concevoir une architecture Zero Trust
- Implémenter le principe du moindre privilège à grande échelle
- Connaître les mécanismes d'authentification moderne (Passkeys, FIDO2)

### Slide 2 : L'identité — nouveau périmètre de sécurité
> "Dans le Cloud, l'identité est le nouveau firewall."

**Pourquoi ?**
- Le périmètre réseau traditionnel n'existe plus
- Les utilisateurs accèdent depuis n'importe où
- Les workloads communiquent entre services Cloud
- Les machines, conteneurs et APIs ont aussi des identités

**Types d'identités dans le Cloud :**
```
┌─────────────────────────────────────────────────┐
│                  IDENTITÉS CLOUD                 │
├─────────────────┬───────────────────────────────┤
│   HUMAINES      │   NON-HUMAINES (NHI)          │
├─────────────────┼───────────────────────────────┤
│ • Utilisateurs  │ • Service Accounts            │
│ • Admins        │ • Rôles IAM (EC2, Lambda...)  │
│ • Développeurs  │ • Managed Identities          │
│ • Externes      │ • API Keys / Tokens           │
│                 │ • Workload Identities          │
│                 │ • Machine Identities (mTLS)    │
│                 │ • CI/CD pipeline identities     │
└─────────────────┴───────────────────────────────┘
```

**Statistique clé :** Les identités non-humaines (NHI) sont 40x plus nombreuses que les identités humaines dans une organisation moyenne et représentent le vecteur d'attaque #1 en 2025.

### Slide 3 : AWS IAM en profondeur
**Structure IAM AWS :**
```
AWS Account
├── Root User (à ne JAMAIS utiliser quotidiennement)
├── IAM Users
│   ├── Access Keys (programmatic)
│   └── Console Password
├── IAM Groups
├── IAM Roles
│   ├── Service Roles (EC2, Lambda...)
│   ├── Cross-Account Roles
│   └── Federation Roles
├── IAM Policies
│   ├── AWS Managed Policies
│   ├── Customer Managed Policies
│   └── Inline Policies
└── Identity Providers (SAML, OIDC)
```

### Slide 4 : Anatomie d'une politique IAM
```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "AllowS3ReadSpecificBucket",
            "Effect": "Allow",
            "Action": [
                "s3:GetObject",
                "s3:ListBucket"
            ],
            "Resource": [
                "arn:aws:s3:::my-secure-bucket",
                "arn:aws:s3:::my-secure-bucket/*"
            ],
            "Condition": {
                "IpAddress": {
                    "aws:SourceIp": "203.0.113.0/24"
                },
                "Bool": {
                    "aws:MultiFactorAuthPresent": "true"
                }
            }
        }
    ]
}
```

**Éléments clés :**
- **Effect** : Allow ou Deny (Deny est toujours prioritaire)
- **Action** : Les API calls autorisées
- **Resource** : Les ARN ciblés (être le plus spécifique possible)
- **Condition** : Contexte additionnel (IP, MFA, heure, tags...)

### Slide 5 : Logique d'évaluation des politiques AWS
```
                    Requête API
                         │
                    ┌────▼────┐
                    │  Deny   │──── Explicit Deny trouvé ? ──→ DENY
                    │ Check   │
                    └────┬────┘
                         │ Non
                    ┌────▼────┐
                    │  SCP    │──── Organization SCP bloque ? ──→ DENY
                    │ Check   │
                    └────┬────┘
                         │ Non
                    ┌────▼────┐
                    │Resource │──── Resource policy Allow ? ──→ ALLOW
                    │ Policy  │     (pour certains cas)
                    └────┬────┘
                         │
                    ┌────▼────┐
                    │Permission│── Permission Boundary bloque ? → DENY
                    │Boundary │
                    └────┬────┘
                         │ Non
                    ┌────▼────┐
                    │ Session │──── Session Policy bloque ? ──→ DENY
                    │ Policy  │
                    └────┬────┘
                         │ Non
                    ┌────▼────────┐
                    │Identity-based│── Allow trouvé ? ──→ ALLOW
                    │   Policy     │
                    └────┬────────┘
                         │ Non
                         ▼
                    IMPLICIT DENY
```

### Slide 6 : Comparaison IAM multi-Cloud

| Concept | AWS | Azure | GCP |
|---------|-----|-------|-----|
| Identité utilisateur | IAM User | Azure AD User | Google Account |
| Groupe | IAM Group | Azure AD Group | Google Group |
| Rôle service | IAM Role | Managed Identity | Service Account |
| Politique | IAM Policy (JSON) | RBAC Role Definition | IAM Policy Binding |
| Organisation | AWS Organizations + SCP | Management Groups | Organization + Folders |
| Annuaire | IAM / Identity Center | Entra ID (ex Azure AD) | Cloud Identity |
| Fédération | SAML/OIDC via Identity Center | Entra ID Federation | Workforce Identity Federation |

### Slide 7 : Fédération d'identités

**SAML 2.0 (Security Assertion Markup Language) :**
```
Utilisateur → SP (AWS) → Redirect → IdP (Okta/ADFS)
    → Authentification → SAML Assertion → SP → Accès
```
- Utilisé pour : SSO entreprise, accès console Cloud
- Le SP (Service Provider) fait confiance à l'IdP (Identity Provider)

**OIDC (OpenID Connect) :**
```
Application → Authorization Server → ID Token (JWT)
    → Resource Server → Validation → Accès
```
- Utilisé pour : Applications web/mobile, workload identity federation
- Basé sur OAuth 2.0 + couche d'identité

**Workload Identity Federation (tendance 2025-2026) :**
- Remplace les clés statiques par des tokens éphémères
- GitHub Actions → AWS/GCP sans stocker de secrets
- Kubernetes → Cloud IAM via OIDC
- Cross-cloud : GCP workload accède à AWS via fédération

```
GitHub Actions OIDC Token
    → AWS STS AssumeRoleWithWebIdentity
    → Temporary Credentials (15min-12h)
    → Accès aux ressources AWS
```

---

# PARTIE 2 — Architecture Zero Trust (45 min)

## 2.2 — Principes et implémentation Zero Trust

### Slide 8 : Du périmétrique au Zero Trust
**Modèle traditionnel (château fort) :**
```
Internet ──→ [Firewall] ──→ DMZ ──→ [Firewall] ──→ Réseau Interne
                                                    (Tout est "trusted")
```
**Problème :** Une fois à l'intérieur, mouvement latéral libre.

**Modèle Zero Trust :**
```
Chaque requête ──→ [Vérification Identité + Contexte + Politique]
                    ──→ Accès minimal et temporaire
                    ──→ Monitoring continu
```

### Slide 9 : Les 7 principes du Zero Trust (NIST SP 800-207)
1. **Toutes les sources de données et services sont des ressources**
2. **Toute communication est sécurisée quel que soit l'emplacement réseau**
3. **L'accès aux ressources est accordé session par session**
4. **L'accès est déterminé par une politique dynamique** (identité, état du device, contexte comportemental)
5. **L'organisation surveille et mesure l'intégrité et la posture de sécurité de tous les actifs**
6. **Toute authentification et autorisation est dynamique et strictement appliquée avant l'accès**
7. **L'organisation collecte un maximum d'informations sur l'état du réseau et des communications pour améliorer sa posture**

### Slide 10 : Architecture Zero Trust — Composants
```
┌─────────────────────────────────────────────────────────────┐
│                     PLAN DE CONTRÔLE                         │
│  ┌──────────┐  ┌──────────────┐  ┌───────────────────────┐  │
│  │  Policy   │  │   Policy     │  │   Trust               │  │
│  │  Engine   │  │   Admin      │  │   Algorithm           │  │
│  │(décision) │  │(application) │  │(scoring contextuel)   │  │
│  └──────────┘  └──────────────┘  └───────────────────────┘  │
└──────────────────────┬──────────────────────────────────────┘
                       │ Décision Allow/Deny
┌──────────────────────▼──────────────────────────────────────┐
│                     PLAN DE DONNÉES                          │
│                                                              │
│  Sujet ──→ [Policy Enforcement Point] ──→ Ressource         │
│  (User/    (Proxy/Gateway/Mesh)           (App/Data/Service) │
│   Device/                                                    │
│   Workload)                                                  │
└─────────────────────────────────────────────────────────────┘

Sources de contexte :
• CDM System (état des assets)
• Threat Intelligence  
• Activity Logs / SIEM
• Identity Provider
• Device Trust (MDM/EDR)
• Data Access Policies
```

### Slide 11 : Micro-segmentation
**Concept :** Diviser le réseau en segments granulaires, chaque segment a ses propres règles d'accès.

**Niveaux de micro-segmentation :**
1. **Réseau** : VPC, subnets, Security Groups (basique)
2. **Application** : Service Mesh (Istio, Linkerd) avec mTLS entre services
3. **Workload** : Politiques par conteneur/pod (Kubernetes Network Policies, Calico, Cilium)
4. **Données** : Contrôle d'accès au niveau de la donnée (Row-Level Security, Column-Level)

**Exemple Kubernetes avec Cilium :**
```yaml
apiVersion: cilium.io/v2
kind: CiliumNetworkPolicy
metadata:
  name: allow-frontend-to-api
spec:
  endpointSelector:
    matchLabels:
      app: api-server
  ingress:
  - fromEndpoints:
    - matchLabels:
        app: frontend
    toPorts:
    - ports:
      - port: "443"
        protocol: TCP
```

### Slide 12 : BeyondCorp — L'implémentation Google
**Historique :** Né après l'attaque Aurora (2009) — Google a décidé de ne plus faire confiance au réseau interne.

**Principes BeyondCorp :**
1. L'accès ne dépend pas du réseau de connexion
2. L'accès est accordé sur la base du contexte (utilisateur + device)
3. L'accès est authentifié, autorisé et chiffré
4. Chaque device a un inventaire et un niveau de confiance

**Composants :**
- **Device Inventory Service** : inventaire de tous les devices
- **Device Trust Engine** : scoring de la posture de sécurité du device
- **Access Proxy** : point d'entrée unique pour toutes les ressources
- **Access Control Engine** : décision d'accès basée sur le contexte
- **SSO + 2FA** : authentification forte obligatoire

### Slide 13 : Zero Trust en pratique — Implémentation progressive
```
Phase 1 : Identité (3-6 mois)
├── SSO pour toutes les applications
├── MFA obligatoire partout
├── Inventaire des identités et accès
└── Élimination des comptes partagés

Phase 2 : Device Trust (6-12 mois)
├── Inventaire des devices
├── MDM/EDR déployé
├── Posture assessment avant accès
└── Conditional Access Policies

Phase 3 : Réseau (12-18 mois)
├── Micro-segmentation
├── Élimination du VPN traditionnel → ZTNA
├── Service Mesh pour les microservices
└── DNS filtering et inspection TLS

Phase 4 : Données & Applications (18-24 mois)
├── Classification des données
├── DLP intégré
├── Monitoring comportemental (UEBA)
└── Automation de la réponse
```

---

# PARTIE 3 — PAM et Authentification Moderne (45 min)

## 2.3 — Privileged Access Management (PAM)

### Slide 14 : Pourquoi le PAM est critique dans le Cloud
**Statistiques :**
- 80% des breaches impliquent des credentials privilégiés compromis
- Le temps moyen pour détecter un abus de privilège : 287 jours
- Les comptes à privilèges sont la cible #1 des attaquants

**Comptes à privilèges dans le Cloud :**
- Root / Global Admin accounts
- Break-glass accounts
- Service accounts avec droits élevés
- CI/CD pipelines avec droits de déploiement
- Database admin accounts
- Kubernetes cluster-admin

### Slide 15 : Just-In-Time (JIT) Access
**Principe :** Aucun accès privilégié permanent. L'accès est accordé à la demande, pour une durée limitée, avec approbation.

```
Développeur: "J'ai besoin d'accéder à la base de production pour débugger"
    │
    ▼
[Demande d'accès via portail PAM]
    │
    ▼
[Approbation par le manager/security team]
    │
    ▼
[Accès accordé pour 2h avec logging renforcé]
    │
    ▼
[Accès automatiquement révoqué après 2h]
    │
    ▼
[Session enregistrée pour audit]
```

**Implémentations Cloud :**
- **AWS** : IAM Roles avec session duration limitée + AWS SSO
- **Azure** : Privileged Identity Management (PIM) — JIT access natif
- **GCP** : PAM (Privileged Access Manager) — lancé en 2024
- **Tools tiers** : CyberArk, HashiCorp Boundary, Teleport

### Slide 16 : Azure PIM — Exemple concret
```
Configuration Azure PIM :
├── Eligible Roles (pas d'accès permanent)
│   ├── Global Administrator → max 1h, MFA + justification + approbation
│   ├── Security Administrator → max 4h, MFA + justification
│   └── Contributor → max 8h, MFA
├── Active Roles (permanent — à minimiser)
│   └── Reader → permanent pour monitoring
├── Settings
│   ├── Require MFA on activation ✓
│   ├── Require justification ✓
│   ├── Require approval ✓ (pour Global Admin)
│   ├── Maximum activation duration : configurable
│   └── Notification to admins on activation ✓
└── Audit
    └── Toutes les activations sont loggées et auditables
```

## 2.4 — Authentification moderne

### Slide 17 : L'évolution de l'authentification
```
Mot de passe seul (faible) 
    → MFA SMS/Email (moyen — SIM swap, phishing) 
    → MFA TOTP/App (bon)
    → Hardware Keys FIDO U2F (très bon)
    → FIDO2/WebAuthn Passkeys (excellent — phishing-resistant)
    → Passwordless (futur standard)
```

### Slide 18 : FIDO2 / WebAuthn — Comment ça marche
```
ENREGISTREMENT :
Utilisateur → [Navigateur/App] → Challenge du serveur
    → [Authenticator génère une paire de clés]
    → Clé publique envoyée au serveur
    → Clé privée reste sur le device (jamais transmise)

AUTHENTIFICATION :
Serveur → Challenge → [Navigateur] → [Authenticator signe avec clé privée]
    → Signature envoyée au serveur → Vérification avec clé publique → Accès
```

**Pourquoi c'est résistant au phishing :**
- La clé privée est liée au domaine exact (origin binding)
- Un site de phishing (ex: g00gle.com) ne peut pas déclencher l'authenticator lié à google.com
- Pas de secret partagé à voler

### Slide 19 : Passkeys — L'avenir sans mot de passe
**Passkeys = FIDO2 credentials synchronisés entre devices**
- Synchronisés via iCloud Keychain (Apple), Google Password Manager, Windows Hello
- Remplacent totalement le mot de passe
- Support Cloud providers :
  - **AWS** : Passkeys supportés pour console (depuis 2024)
  - **Azure/Microsoft** : Passkeys via Microsoft Authenticator
  - **GCP** : Passkeys via compte Google

**Déploiement entreprise :**
1. Phase 1 : Passkeys comme 2ème facteur (en plus du mot de passe)
2. Phase 2 : Passkeys comme facteur principal (mot de passe en backup)
3. Phase 3 : Passwordless — suppression des mots de passe

### Slide 20 : Conditional Access — Accès adaptatif
**Signaux évalués à chaque authentification :**
```
┌─────────────┐   ┌──────────────┐   ┌────────────────┐
│ Identité     │   │ Device        │   │ Localisation   │
│ • Qui ?      │   │ • Compliant ? │   │ • Pays/IP ?    │
│ • Quel rôle ?│   │ • Géré ?      │   │ • Réseau ?     │
│ • Risque ?   │   │ • OS à jour ? │   │ • VPN ?        │
└──────┬──────┘   └──────┬───────┘   └──────┬─────────┘
       │                  │                   │
       └──────────────────┼───────────────────┘
                          │
                    ┌─────▼──────┐
                    │  DÉCISION   │
                    │ D'ACCÈS     │
                    ├─────────────┤
                    │ • Allow     │
                    │ • Block     │
                    │ • MFA requis│
                    │ • Limité    │
                    │ • Session   │
                    │   courte    │
                    └─────────────┘
```

**Exemples de règles :**
| Condition | Action |
|-----------|--------|
| Device non géré + accès admin | Bloquer |
| Pays inhabituel + accès données sensibles | MFA step-up |
| Device compliant + réseau corporate | Accès normal |
| Risque utilisateur élevé (Identity Protection) | Forcer changement mot de passe |
| Application legacy ne supportant pas MFA | Bloquer ou accès limité |

---

# PARTIE 4 — Atelier Pratique (45 min)

## Atelier : Audit IAM et détection de privilèges excessifs

### Exercice 1 : Analyse de politiques IAM (20 min)

**Contexte :** Vous auditez les politiques IAM d'une startup qui utilise AWS. On vous fournit les politiques suivantes. Identifiez les problèmes de sécurité et proposez des corrections.

**Politique A — "DeveloperPolicy" :**
```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": "*",
            "Resource": "*"
        }
    ]
}
```

**Problèmes à identifier :**
- ❌ Accès administrateur complet ("Action": "*", "Resource": "*")
- ❌ Aucune condition (pas de MFA, pas de restriction IP)
- ❌ Pas de séparation des environnements (dev/staging/prod)

**Correction proposée :**
```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Sid": "AllowDevelopmentResources",
            "Effect": "Allow",
            "Action": [
                "ec2:Describe*",
                "ec2:StartInstances",
                "ec2:StopInstances",
                "s3:GetObject",
                "s3:PutObject",
                "s3:ListBucket",
                "logs:GetLogEvents",
                "logs:FilterLogEvents",
                "cloudwatch:GetMetricData"
            ],
            "Resource": "*",
            "Condition": {
                "StringEquals": {
                    "aws:RequestedRegion": "eu-west-1",
                    "ec2:ResourceTag/Environment": "development"
                }
            }
        },
        {
            "Sid": "DenyProductionAccess",
            "Effect": "Deny",
            "Action": "*",
            "Resource": "*",
            "Condition": {
                "StringEquals": {
                    "ec2:ResourceTag/Environment": "production"
                }
            }
        }
    ]
}
```

**Politique B — "CI-CD-Pipeline" :**
```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Action": [
                "iam:CreateUser",
                "iam:CreateAccessKey",
                "iam:AttachUserPolicy",
                "iam:PutUserPolicy"
            ],
            "Resource": "*"
        },
        {
            "Effect": "Allow",
            "Action": "sts:AssumeRole",
            "Resource": "*"
        }
    ]
}
```

**Problèmes à identifier :**
- ❌ La pipeline CI/CD peut créer des utilisateurs IAM → escalade de privilèges
- ❌ La pipeline peut assumer N'IMPORTE QUEL rôle → mouvement latéral
- ❌ Pas de restriction sur les ressources (Resource: "*")
- ❌ Pas de Permission Boundary

**Politique C — Trust Policy d'un rôle :**
```json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": {
                "AWS": "*"
            },
            "Action": "sts:AssumeRole"
        }
    ]
}
```

**Problème critique :**
- ❌ N'importe quel compte AWS dans le monde peut assumer ce rôle !
- Correction : restreindre le Principal à des comptes/rôles spécifiques + ExternalId

### Exercice 2 : Design d'architecture Zero Trust (25 min)

**Scénario :** 
Votre entreprise (500 employés) migre vers le Cloud (Azure). Actuellement :
- VPN pour l'accès distant
- Active Directory on-premise
- Applications internes accessibles uniquement via le VPN
- Pas de MDM
- Mots de passe + SMS comme 2FA

**Mission :** Concevoir une architecture Zero Trust en 3 phases (6, 12, 18 mois).

**Livrables attendus :**
1. Diagramme d'architecture cible
2. Plan de migration en 3 phases avec priorités
3. Choix des technologies/services Azure
4. Critères de succès mesurables pour chaque phase
5. Risques et mitigations

**Éléments de correction :**

**Phase 1 (6 mois) — Identité :**
- Migration AD → Entra ID (hybrid)
- Déploiement MFA → Passkeys/FIDO2 pour admins, Authenticator App pour tous
- Conditional Access Policies de base
- SSO pour toutes les applications SaaS
- KPI : 100% MFA, 0 comptes partagés

**Phase 2 (12 mois) — Device & Accès :**
- Intune (MDM) pour tous les devices corporate
- Device compliance policies
- Remplacement du VPN par Azure AD Application Proxy / ZTNA
- PIM pour tous les rôles privilégiés
- KPI : 100% devices gérés, temps moyen d'accès privilégié < 4h

**Phase 3 (18 mois) — Données & Monitoring :**
- Microsoft Purview pour la classification des données
- DLP policies
- Microsoft Sentinel (SIEM) avec UEBA
- Automated response playbooks
- KPI : 100% données classifiées, MTTD < 1h pour les incidents identity

---

# Ressources complémentaires

- **NIST SP 800-207** : Zero Trust Architecture
- **CISA Zero Trust Maturity Model** : https://www.cisa.gov/zero-trust-maturity-model
- **Google BeyondCorp Papers** : research.google/pubs
- **AWS IAM Best Practices** : docs.aws.amazon.com
- **Microsoft Zero Trust documentation** : learn.microsoft.com/security/zero-trust

---

# Devoir pour la prochaine séance
- Documenter l'architecture IAM actuelle de votre organisation (anonymisée)
- Identifier 3 quick wins Zero Trust applicables immédiatement
- Lire NIST SP 800-207 (sections 2 et 3)
