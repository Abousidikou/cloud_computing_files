# SÉANCE 3 — Sécurité des Infrastructures et Réseaux Cloud
## Durée : 3h | Master 1 MASSI

---

# PARTIE 1 — Sécurisation Réseau Cloud (45 min)

## 3.1 — Architecture réseau sécurisée dans le Cloud

### Slide 1 : Objectifs pédagogiques
- Concevoir une architecture réseau Cloud sécurisée
- Maîtriser les mécanismes de chiffrement Cloud
- Comprendre la gestion des clés cryptographiques
- Savoir protéger contre les attaques DDoS et applicatives

### Slide 2 : VPC (Virtual Private Cloud) — Fondations
**Un VPC est votre réseau privé isolé dans le Cloud.**

```
┌─────────────────────────── VPC (10.0.0.0/16) ───────────────────────────┐
│                                                                          │
│  ┌─── AZ-a ──────────────────┐   ┌─── AZ-b ──────────────────┐         │
│  │                            │   │                            │         │
│  │  ┌── Public Subnet ─────┐ │   │  ┌── Public Subnet ─────┐ │         │
│  │  │  10.0.1.0/24         │ │   │  │  10.0.3.0/24         │ │         │
│  │  │  • NAT Gateway       │ │   │  │  • Load Balancer      │ │         │
│  │  │  • Bastion Host      │ │   │  │  • WAF                │ │         │
│  │  └──────────────────────┘ │   │  └──────────────────────┘ │         │
│  │                            │   │                            │         │
│  │  ┌── Private Subnet ────┐ │   │  ┌── Private Subnet ────┐ │         │
│  │  │  10.0.2.0/24         │ │   │  │  10.0.4.0/24         │ │         │
│  │  │  • App Servers       │ │   │  │  • App Servers        │ │         │
│  │  └──────────────────────┘ │   │  └──────────────────────┘ │         │
│  │                            │   │                            │         │
│  │  ┌── Data Subnet ───────┐ │   │  ┌── Data Subnet ───────┐ │         │
│  │  │  10.0.10.0/24        │ │   │  │  10.0.11.0/24        │ │         │
│  │  │  • RDS Database      │ │   │  │  • RDS Replica        │ │         │
│  │  │  • ElastiCache       │ │   │  │  • ElastiCache        │ │         │
│  │  └──────────────────────┘ │   │  └──────────────────────┘ │         │
│  └────────────────────────────┘   └────────────────────────────┘         │
│                                                                          │
│  Internet Gateway          NAT Gateway          VPC Endpoints            │
└──────────────────────────────────────────────────────────────────────────┘
```

### Slide 3 : Couches de sécurité réseau
```
┌─────────────────────────────────────────────┐
│  Couche 1 : VPC & Subnets                   │  Isolation réseau
│  ├── Public Subnets (DMZ)                    │
│  ├── Private Subnets (Applications)          │
│  └── Isolated Subnets (Données)              │
├─────────────────────────────────────────────┤
│  Couche 2 : NACLs (Network ACLs)            │  Stateless, subnet-level
│  ├── Rules Inbound                           │
│  └── Rules Outbound                          │
├─────────────────────────────────────────────┤
│  Couche 3 : Security Groups                  │  Stateful, instance-level
│  ├── Allow rules only (pas de Deny)          │
│  └── Référencement par SG ID                 │
├─────────────────────────────────────────────┤
│  Couche 4 : Host-level Firewall              │  iptables/nftables, Windows FW
├─────────────────────────────────────────────┤
│  Couche 5 : Application-level               │  WAF, API Gateway, mTLS
└─────────────────────────────────────────────┘
```

### Slide 4 : Security Groups vs NACLs

| Caractéristique | Security Group | NACL |
|-----------------|---------------|------|
| Niveau | Instance/ENI | Subnet |
| État | **Stateful** (retour auto) | **Stateless** (règles in+out) |
| Règles | Allow uniquement | Allow + Deny |
| Évaluation | Toutes les règles | Ordre numérique (1ère match) |
| Par défaut | Deny all inbound | Allow all |
| Best practice | Principal mécanisme | Couche de défense additionnelle |

**Exemple Security Group — Application web :**
```
Inbound Rules:
┌──────────┬──────────┬──────────┬──────────────────┐
│ Type     │ Protocol │ Port     │ Source            │
├──────────┼──────────┼──────────┼──────────────────┤
│ HTTPS    │ TCP      │ 443      │ sg-alb-public    │
│ Custom   │ TCP      │ 8080     │ sg-monitoring    │
└──────────┴──────────┴──────────┴──────────────────┘

Outbound Rules:
┌──────────┬──────────┬──────────┬──────────────────┐
│ Type     │ Protocol │ Port     │ Destination       │
├──────────┼──────────┼──────────┼──────────────────┤
│ MySQL    │ TCP      │ 3306     │ sg-database      │
│ HTTPS    │ TCP      │ 443      │ 0.0.0.0/0        │
└──────────┴──────────┴──────────┴──────────────────┘
```

### Slide 5 : VPC Endpoints — Garder le trafic privé
**Problème :** Par défaut, accéder à S3 ou DynamoDB depuis un VPC passe par Internet.

**Solution : VPC Endpoints**

**Gateway Endpoints (gratuit) :**
- S3, DynamoDB
- Route table entry → trafic reste dans le réseau AWS

**Interface Endpoints (PrivateLink) :**
- Tous les autres services AWS (SQS, SNS, KMS, ECR, etc.)
- Crée une ENI dans votre subnet avec IP privée
- Le service est accessible via une IP privée

**Pourquoi c'est critique pour la sécurité :**
1. Le trafic ne traverse jamais Internet
2. Combiné avec des VPC Endpoint Policies → contrôle fin
3. Empêche l'exfiltration de données via les services AWS

```json
// VPC Endpoint Policy — restreindre à un bucket spécifique
{
    "Statement": [
        {
            "Effect": "Allow",
            "Principal": "*",
            "Action": "s3:GetObject",
            "Resource": "arn:aws:s3:::my-authorized-bucket/*"
        }
    ]
}
```

### Slide 6 : AWS PrivateLink — Connexions privées entre services
```
┌─── Votre VPC ───────┐         ┌─── VPC du Service ──┐
│                      │         │                      │
│  Consumer ──→ ENI ───┼── AWS ──┼──→ NLB ──→ Service  │
│           (Interface │  Backbone│                      │
│            Endpoint) │         │                      │
└──────────────────────┘         └──────────────────────┘
```

**Use cases :**
- Accéder à des services SaaS tiers de manière privée
- Exposer vos services à des partenaires sans Internet
- Communication inter-VPC sans VPC Peering

### Slide 7 : Architecture réseau multi-comptes (AWS)
```
┌─── AWS Organization ───────────────────────────────────────────┐
│                                                                 │
│  ┌── Network Account ─────────────────────────────────────┐    │
│  │  Transit Gateway (hub central)                          │    │
│  │  ├── VPC Shared Services (DNS, AD, monitoring)          │    │
│  │  ├── VPC Inspection (IDS/IPS - Network Firewall)        │    │
│  │  └── Connexions : VPN, Direct Connect                   │    │
│  └─────────────────────────────────────────────────────────┘    │
│       │              │               │                          │
│  ┌────▼──────┐  ┌────▼──────┐  ┌────▼──────┐                  │
│  │ Dev VPC   │  │ Staging   │  │ Prod VPC  │                  │
│  │ Account   │  │ VPC Acct  │  │ Account   │                  │
│  └───────────┘  └───────────┘  └───────────┘                  │
│                                                                 │
│  ┌── Security Account ────────────────────────────────────┐    │
│  │  • GuardDuty (delegated admin)                          │    │
│  │  • Security Hub                                         │    │
│  │  • CloudTrail (organization trail)                      │    │
│  │  • Config Rules                                         │    │
│  └─────────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────────┘
```

---

# PARTIE 2 — Chiffrement dans le Cloud (45 min)

## 3.2 — Chiffrement en transit, au repos et en usage

### Slide 8 : Les 3 états des données et leur protection
```
┌──────────────────────────────────────────────────┐
│           DONNÉES EN TRANSIT                      │
│  • TLS 1.3 (HTTPS, gRPC-TLS)                    │
│  • mTLS entre services                           │
│  • VPN IPSec / WireGuard                         │
│  • Certificate pinning                           │
│  Risque : interception, MITM                     │
├──────────────────────────────────────────────────┤
│           DONNÉES AU REPOS                        │
│  • AES-256 (disques, S3, bases de données)       │
│  • Server-Side Encryption (SSE)                  │
│  • Client-Side Encryption (CSE)                  │
│  Risque : accès physique, vol de snapshots       │
├──────────────────────────────────────────────────┤
│           DONNÉES EN USAGE                        │
│  • Confidential Computing (TEE/Enclaves)         │
│  • Homomorphic Encryption (encore limité)        │
│  • Secure Multi-Party Computation                │
│  Risque : dump mémoire, side-channel attacks     │
└──────────────────────────────────────────────────┘
```

### Slide 9 : TLS 1.3 — Améliorations par rapport à TLS 1.2
| Aspect | TLS 1.2 | TLS 1.3 |
|--------|---------|---------|
| Handshake | 2 round trips | **1 round trip** (0-RTT possible) |
| Cipher suites | Nombreuses (dont faibles) | **5 suites sécurisées uniquement** |
| Forward Secrecy | Optionnel | **Obligatoire** (ECDHE) |
| Algorithmes retirés | RSA key exchange, RC4, SHA-1 | N/A — retirés |
| Performance | Plus lent | **Plus rapide** |

**mTLS (mutual TLS) — Authentification bidirectionnelle :**
```
Client                          Serveur
  │── ClientHello ──────────────→│
  │←── ServerHello + Cert ───────│
  │── Client Cert + Verify ─────→│  ← Le client prouve aussi son identité
  │←── Finished ─────────────────│
  │←── Application Data ────────→│
```
- Utilisé dans : Service Mesh (Istio, Linkerd), communication inter-microservices
- Chaque pod/service a son propre certificat (géré automatiquement par le mesh)

### Slide 10 : Chiffrement au repos — Options par service AWS

| Service | SSE par défaut | Options de clé |
|---------|---------------|----------------|
| S3 | Oui (SSE-S3, depuis 2023) | SSE-S3, SSE-KMS, SSE-C |
| EBS | Oui (depuis 2024) | aws/ebs, CMK |
| RDS | Configurable | aws/rds, CMK |
| DynamoDB | Oui | AWS owned, AWS managed, CMK |
| Lambda (env vars) | Oui | aws/lambda, CMK |

**Types de clés :**
- **SSE-S3** : AWS gère tout (clé + rotation) — simplicité maximale
- **SSE-KMS** : Vous contrôlez la clé dans KMS — audit via CloudTrail
- **SSE-C** : Vous fournissez la clé à chaque requête — contrôle maximal
- **Client-Side Encryption** : Données chiffrées AVANT l'envoi au Cloud

### Slide 11 : Confidential Computing — Protéger les données en usage
**Problème :** Même chiffrées au repos et en transit, les données sont en clair en mémoire lors du traitement.

**Solution : Trusted Execution Environments (TEE)**
```
┌─────────────────────────────────────┐
│          Serveur physique            │
│  ┌───────────────────────────────┐  │
│  │    Enclave sécurisée (TEE)    │  │
│  │  ┌─────────────────────────┐  │  │
│  │  │  Code + Données         │  │  │
│  │  │  (isolés et chiffrés    │  │  │
│  │  │   en mémoire)           │  │  │
│  │  └─────────────────────────┘  │  │
│  │  • Même le provider Cloud     │  │
│  │    NE PEUT PAS accéder        │  │
│  │  • Attestation cryptographique│  │
│  └───────────────────────────────┘  │
│                                      │
│  OS / Hypervisor (non trusted)       │
└─────────────────────────────────────┘
```

**Implémentations :**
- **AWS** : Nitro Enclaves (isolation au niveau de l'instance EC2)
- **Azure** : Confidential VMs (AMD SEV-SNP, Intel TDX), Confidential Containers
- **GCP** : Confidential VMs, Confidential GKE Nodes

**Use cases :**
- Traitement de données médicales (HIPAA)
- Calculs financiers multi-parties
- Protection des modèles ML (IP)
- Traitement de données dans un Cloud non-trusté

---

## 3.3 — Gestion des clés cryptographiques

### Slide 12 : KMS (Key Management Service) — Architecture
```
┌─────────────────────────────────────────────────────────┐
│                    AWS KMS                               │
│                                                          │
│  ┌─── Customer Master Key (CMK) ──────────────────────┐ │
│  │  • Metadata (ARN, description, state)               │ │
│  │  • Key material (dans HSM FIPS 140-2 Level 3)       │ │
│  │  • Key policy (qui peut utiliser/gérer)              │ │
│  │  • Rotation automatique (optionnelle, 1 an)         │ │
│  └──────────────────────────────────────────────────────┘ │
│                         │                                 │
│                    ┌────▼────┐                            │
│                    │ Encrypt │                            │
│                    │ Decrypt │                            │
│                    │ GenerateDataKey                      │
│                    └─────────┘                            │
│                                                          │
│  ENVELOPE ENCRYPTION :                                   │
│  CMK → chiffre → Data Key → chiffre → Données           │
│  (la CMK ne quitte JAMAIS le HSM)                        │
└──────────────────────────────────────────────────────────┘
```

### Slide 13 : Envelope Encryption — Comment ça marche
```
CHIFFREMENT :
1. App demande à KMS : GenerateDataKey(CMK-ID)
2. KMS retourne :
   - Data Key en clair (pour chiffrer les données)
   - Data Key chiffrée (par la CMK)
3. App chiffre les données avec la Data Key en clair
4. App stocke : [Données chiffrées] + [Data Key chiffrée]
5. App SUPPRIME la Data Key en clair de la mémoire

DÉCHIFFREMENT :
1. App envoie à KMS : Decrypt(Data Key chiffrée)
2. KMS utilise la CMK pour déchiffrer → retourne Data Key en clair
3. App déchiffre les données avec la Data Key
4. App SUPPRIME la Data Key en clair de la mémoire
```

**Avantages :**
- La CMK ne quitte jamais le HSM
- Les données peuvent faire des Go/To → pas besoin de tout envoyer à KMS
- Rotation de la CMK ne nécessite pas de re-chiffrer toutes les données

### Slide 14 : BYOK vs HYOK vs Cloud-native

| Modèle | Description | Contrôle | Complexité |
|--------|-------------|----------|-----------|
| **Cloud-native** | Provider génère et gère la clé | Faible | Faible |
| **BYOK** (Bring Your Own Key) | Vous importez votre clé dans le KMS du provider | Moyen | Moyen |
| **HYOK** (Hold Your Own Key) | Vous gardez la clé hors du Cloud (External KMS) | Élevé | Élevé |
| **Client-Side** | Chiffrement avant envoi, provider ne voit jamais le clair | Total | Très élevé |

**AWS External Key Store (XKS) — HYOK :**
```
AWS Service → KMS → XKS Proxy → Votre HSM on-premise
                                 (la clé ne quitte JAMAIS votre contrôle)
```

### Slide 15 : Bonnes pratiques de gestion des clés
1. **Séparation des rôles** : celui qui gère la clé ≠ celui qui accède aux données
2. **Rotation automatique** : activer la rotation annuelle minimum
3. **Audit** : chaque utilisation de clé doit être loggée (CloudTrail pour KMS)
4. **Suppression contrôlée** : période d'attente avant suppression (7-30 jours)
5. **Multi-région** : répliquer les clés pour la DR (multi-region keys)
6. **Granularité** : une clé par classification de données, pas une clé unique
7. **Least privilege** : key policies restrictives

```json
// Key Policy — Seul le rôle de l'application peut déchiffrer
{
    "Statement": [
        {
            "Sid": "AllowDecryptForAppOnly",
            "Effect": "Allow",
            "Principal": {
                "AWS": "arn:aws:iam::123456789:role/app-production-role"
            },
            "Action": [
                "kms:Decrypt",
                "kms:GenerateDataKey"
            ],
            "Resource": "*",
            "Condition": {
                "StringEquals": {
                    "kms:ViaService": "s3.eu-west-1.amazonaws.com"
                }
            }
        }
    ]
}
```

---

# PARTIE 3 — Protection DDoS et WAF (30 min)

## 3.4 — Protection contre les attaques réseau et applicatives

### Slide 16 : Taxonomie des attaques DDoS
```
┌─────────────────────────────────────────────────────────┐
│  Couche 3/4 — Attaques volumétriques                    │
│  • UDP Flood, SYN Flood, ICMP Flood                    │
│  • Amplification (DNS, NTP, Memcached)                  │
│  • Objectif : saturer la bande passante                 │
│  • Volume : jusqu'à plusieurs Tbps                      │
├─────────────────────────────────────────────────────────┤
│  Couche 6 — Attaques protocolaires                      │
│  • SSL/TLS exhaustion                                   │
│  • Fragmentation attacks                                │
│  • Objectif : épuiser les resources de traitement       │
├─────────────────────────────────────────────────────────┤
│  Couche 7 — Attaques applicatives                       │
│  • HTTP Flood, Slowloris, API abuse                     │
│  • Requêtes légitimes en apparence                      │
│  • Objectif : épuiser l'application / la base de données│
│  • Plus difficiles à détecter                           │
└─────────────────────────────────────────────────────────┘
```

### Slide 17 : Solutions de protection DDoS Cloud

**AWS Shield :**
| Feature | Shield Standard (gratuit) | Shield Advanced ($3000/mois) |
|---------|--------------------------|-------------------------------|
| Protection L3/L4 | ✅ Automatique | ✅ Renforcée |
| Protection L7 | ❌ | ✅ Avec WAF |
| DDoS Response Team | ❌ | ✅ 24/7 (DRT) |
| Cost protection | ❌ | ✅ Crédit si scaling DDoS |
| Visibilité | Basique | ✅ Dashboard détaillé |

**Azure DDoS Protection :**
- Standard : protection L3/L4 automatique avec ML-based detection
- Intégration native avec Azure Monitor et NSGs

**GCP Cloud Armor :**
- Protection DDoS L3/L4 intégrée au Global Load Balancer
- WAF rules (OWASP Top 10, custom rules)
- Adaptive Protection (ML) pour détecter les patterns anormaux

### Slide 18 : WAF (Web Application Firewall) Cloud-natif
```
Internet → CloudFront/ALB → [AWS WAF] → Application
                               │
                    ┌──────────┤
                    │  Rules   │
                    ├──────────┤
                    │ • Rate limiting (ex: 2000 req/5min par IP)
                    │ • IP reputation lists (AWS Managed)
                    │ • Geo-blocking (pays non autorisés)
                    │ • SQL Injection protection
                    │ • XSS protection
                    │ • Size constraints
                    │ • Regex pattern matching
                    │ • Bot Control (AWS Managed)
                    │ • Account Takeover Prevention (ATP)
                    │ • Custom rules
                    └──────────┘
```

**Exemple de règle WAF — Rate Limiting :**
```json
{
    "Name": "RateLimitPerIP",
    "Priority": 1,
    "Action": { "Block": {} },
    "Statement": {
        "RateBasedStatement": {
            "Limit": 2000,
            "AggregateKeyType": "IP",
            "ScopeDownStatement": {
                "ByteMatchStatement": {
                    "SearchString": "/api/login",
                    "FieldToMatch": { "UriPath": {} },
                    "TextTransformations": [{ "Priority": 0, "Type": "NONE" }],
                    "PositionalConstraint": "STARTS_WITH"
                }
            }
        }
    },
    "VisibilityConfig": {
        "SampledRequestsEnabled": true,
        "CloudWatchMetricsEnabled": true,
        "MetricName": "RateLimitLogin"
    }
}
```

### Slide 19 : Architecture de protection multi-couches
```
                    Internet
                       │
                  ┌────▼─────┐
                  │ CloudFlare│  CDN + DDoS L3/L4/L7
                  │ / Akamai  │  (ou CloudFront)
                  └────┬─────┘
                       │
                  ┌────▼─────┐
                  │   WAF     │  OWASP rules, bot protection
                  │           │  rate limiting, geo-blocking
                  └────┬─────┘
                       │
                  ┌────▼─────┐
                  │   ALB     │  TLS termination
                  │           │  routing rules
                  └────┬─────┘
                       │
                  ┌────▼─────┐
                  │ Security  │  Stateful firewall
                  │ Groups    │  per-instance
                  └────┬─────┘
                       │
                  ┌────▼─────┐
                  │Application│  Input validation
                  │  Code     │  authentication
                  └──────────┘
```

---

# PARTIE 4 — Atelier Pratique (30 min)

## Atelier : Audit de configuration réseau Cloud

### Exercice : Misconfiguration Hunting

**Contexte :** Vous êtes auditeur sécurité. On vous présente la configuration d'une infrastructure AWS. Identifiez TOUTES les failles de sécurité.

**Architecture présentée :**
```
VPC: 10.0.0.0/16, Region: us-east-1

Subnet-public (10.0.1.0/24):
  - EC2 "web-server": 
    - Security Group: Inbound SSH (22) from 0.0.0.0/0
    - Security Group: Inbound HTTP (80) from 0.0.0.0/0
    - Security Group: Inbound HTTPS (443) from 0.0.0.0/0
    - Public IP: Yes
    - IMDSv1 enabled
    - No encryption on EBS volume
    
  - EC2 "bastion":
    - Security Group: Inbound SSH (22) from 0.0.0.0/0
    - Key pair: shared-key.pem (partagée entre 5 développeurs)
    - Public IP: Elastic IP

Subnet-private (10.0.2.0/24):
  - RDS MySQL:
    - Security Group: Inbound MySQL (3306) from 10.0.0.0/16
    - Public accessibility: Yes
    - Encryption: Disabled
    - Automated backups: Disabled
    - Multi-AZ: No
    
  - EC2 "app-server":
    - IAM Role: AdministratorAccess
    - Security Group: Inbound ALL from 10.0.1.0/24

S3 Bucket "company-data":
  - Bucket policy: Public read
  - Versioning: Disabled
  - Encryption: Disabled
  - Logging: Disabled

No NACLs configured (default allow all)
No VPC Flow Logs enabled
No CloudTrail enabled
NAT Gateway: None (instances privées accèdent à Internet via... rien)
```

### Failles à identifier (corrigé)

| # | Faille | Sévérité | Remediation |
|---|--------|----------|-------------|
| 1 | SSH ouvert au monde (0.0.0.0/0) sur web-server | **Critique** | Supprimer SSH, utiliser SSM Session Manager |
| 2 | SSH ouvert au monde sur bastion | **Haute** | Restreindre aux IPs connues ou utiliser SSM |
| 3 | Clé SSH partagée entre 5 devs | **Haute** | Clé individuelle par dev ou SSM |
| 4 | HTTP (80) ouvert — pas de redirection HTTPS | **Moyenne** | Forcer HTTPS, redirect 301 |
| 5 | IMDSv1 activé sur web-server | **Critique** | Passer en IMDSv2 (hop limit = 1) |
| 6 | EBS non chiffré | **Haute** | Activer le chiffrement par défaut |
| 7 | RDS publicly accessible | **Critique** | Désactiver l'accès public |
| 8 | RDS SG trop large (tout le VPC /16) | **Moyenne** | Restreindre au subnet app uniquement |
| 9 | RDS non chiffré | **Haute** | Activer le chiffrement (nécessite re-création) |
| 10 | RDS backups désactivés | **Haute** | Activer avec rétention 7+ jours |
| 11 | RDS single-AZ | **Moyenne** | Activer Multi-AZ pour la production |
| 12 | App-server avec AdministratorAccess | **Critique** | Principe du moindre privilège |
| 13 | App-server SG: ALL traffic from public subnet | **Haute** | Restreindre aux ports nécessaires |
| 14 | S3 bucket public read | **Critique** | Bloquer l'accès public, utiliser des policies |
| 15 | S3 sans versioning | **Moyenne** | Activer le versioning |
| 16 | S3 sans chiffrement | **Haute** | Activer SSE-S3 ou SSE-KMS |
| 17 | S3 sans logging | **Moyenne** | Activer server access logging |
| 18 | Pas de NACLs configurés | **Moyenne** | Ajouter des NACLs restrictifs |
| 19 | Pas de VPC Flow Logs | **Haute** | Activer les Flow Logs |
| 20 | Pas de CloudTrail | **Critique** | Activer CloudTrail multi-région |
| 21 | Pas de NAT Gateway pour le subnet privé | **Moyenne** | Ajouter un NAT GW pour les updates |

### Architecture corrigée (cible)
```
VPC: 10.0.0.0/16
├── VPC Flow Logs → CloudWatch Logs
├── CloudTrail → S3 (chiffré, log file validation)
│
├── Subnet-public (10.0.1.0/24)
│   ├── ALB + WAF + Shield
│   │   └── SG: HTTPS (443) from 0.0.0.0/0 uniquement
│   ├── NAT Gateway
│   └── PAS de bastion → SSM Session Manager
│
├── Subnet-app (10.0.2.0/24)
│   └── EC2 App Servers
│       ├── SG: 8080 from sg-alb uniquement
│       ├── IAM Role: permissions minimales
│       ├── IMDSv2 enforced
│       └── EBS chiffré (KMS CMK)
│
├── Subnet-data (10.0.3.0/24)
│   └── RDS MySQL
│       ├── SG: 3306 from sg-app uniquement
│       ├── Public access: DISABLED
│       ├── Encryption: KMS CMK
│       ├── Backups: 14 jours
│       ├── Multi-AZ: Yes
│       └── IAM authentication
│
└── S3 "company-data"
    ├── Block Public Access: ALL
    ├── Versioning: Enabled
    ├── Encryption: SSE-KMS
    ├── Bucket policy: deny non-SSL
    ├── Access logging: Enabled
    └── Lifecycle rules configurées
```

---

# Ressources complémentaires
- **AWS VPC Security Best Practices** : docs.aws.amazon.com
- **CIS AWS Foundations Benchmark** : sections réseau et chiffrement
- **AWS Well-Architected Framework — Security Pillar**
- **Outil : Prowler** — scan automatisé de la configuration AWS

---

# Devoir pour la prochaine séance
- Scanner un environnement AWS (free tier ou sandbox) avec Prowler
- Produire un rapport des 5 findings les plus critiques avec recommandations
- Lire le AWS Security Best Practices whitepaper (chapitres Infrastructure Protection et Data Protection)
