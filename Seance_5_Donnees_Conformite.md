# SÉANCE 5 — Sécurité des Données et Conformité Réglementaire
## Durée : 3h | Master 1 MASSI

---

> **Préambule :** Mesdames, Messieurs, cette séance est probablement celle qui aura le plus d'impact direct sur votre quotidien professionnel. La sécurité technique est nécessaire mais insuffisante si elle n'est pas encadrée par une gouvernance des données solide et une conformité réglementaire rigoureuse. J'ai vu trop d'organisations techniquement excellentes se retrouver en difficulté devant un régulateur parce qu'elles ne pouvaient pas démontrer leur conformité. La preuve de sécurité est aussi importante que la sécurité elle-même.

---

# PARTIE 1 — Gouvernance et Classification des Données (40 min)

## 5.1 — Classification et gouvernance des données dans le Cloud

### Slide 1 : Objectifs pédagogiques
- Mettre en place une gouvernance des données Cloud
- Maîtriser les techniques de protection des données (DLP, tokenisation, anonymisation)
- Naviguer dans le paysage réglementaire (RGPD, NIS2, DORA, SecNumCloud)
- Préparer et réussir un audit de conformité Cloud

### Slide 2 : Le cycle de vie des données dans le Cloud
```
┌────────┐   ┌────────┐   ┌─────────┐   ┌──────────┐   ┌──────────┐   ┌────────────┐
│Création│──→│Stockage│──→│Utilisation──→│Partage   │──→│Archivage │──→│Destruction │
└────────┘   └────────┘   └─────────┘   └──────────┘   └──────────┘   └────────────┘
     │            │            │              │              │               │
     ▼            ▼            ▼              ▼              ▼               ▼
Classification  Chiffrement  Contrôle     DLP           Rétention      Suppression
Labelling       Redondance   d'accès      Watermarking  Compliance     sécurisée
Ownership       Backup       Audit trail  Consentement  Cold storage   Crypto-shredding
```

**Question fondamentale :** À chaque étape, savez-vous :
1. **Où** sont vos données ?
2. **Qui** y accède ?
3. **Comment** sont-elles protégées ?
4. **Pourquoi** les conservez-vous ?
5. **Jusqu'à quand** devez-vous les garder ?

### Slide 3 : Classification des données — Schéma typique

| Niveau | Label | Description | Exemples | Contrôles |
|--------|-------|-------------|----------|-----------|
| **C4** | **Très Secret** | Compromission = impact vital | Clés de chiffrement maîtres, plans stratégiques M&A | Chiffrement HYOK, accès nommé, MFA physique, monitoring temps réel |
| **C3** | **Confidentiel** | Compromission = impact majeur | Données personnelles sensibles, données financières, code source critique | Chiffrement KMS, RBAC strict, DLP, audit |
| **C2** | **Interne** | Compromission = impact modéré | Emails internes, documentation projet | Chiffrement en transit+repos, authentification |
| **C1** | **Public** | Aucun impact si divulgué | Site web public, documentation publique | Intégrité (pas de modification non autorisée) |

**Mise en œuvre dans le Cloud :**
```
AWS :
├── S3 → Object tags (Classification: C3)
├── RDS → Tags sur les instances
├── Macie → Découverte automatique de données sensibles (PII, PHI, PCI)
└── Resource Groups → Regrouper par classification

Azure :
├── Purview → Data Catalog + Classification automatique
├── Information Protection → Labels sur les documents
├── Sensitivity Labels → Propagation automatique
└── Data Governance → Lignage des données

GCP :
├── DLP API → Détection de données sensibles
├── Data Catalog → Classification et metadata
├── Labels → Sur toutes les ressources
└── VPC Service Controls → Périmètre par classification
```

### Slide 4 : Data Sovereignty et localisation des données

**Le problème :** Quand vous stockez des données dans le Cloud, **où** sont-elles physiquement ?

```
Votre entreprise (France)
    │
    ├── AWS eu-west-3 (Paris) ← données primaires
    │   └── Mais : le support AWS peut-il y accéder depuis les US ?
    │
    ├── Azure France Central ← backups
    │   └── Mais : Entra ID est-il traité en France ?
    │
    └── SaaS (Salesforce, Slack, etc.)
        └── Mais : où sont les données ? Sous-traitants ?
```

**Points de vigilance :**
- **CLOUD Act (US)** : les autorités US peuvent exiger l'accès aux données stockées par des entreprises US, même hors US
- **FISA 702** : surveillance des non-US persons
- **Schrems II** : invalidation du Privacy Shield, nécessité de garanties supplémentaires pour les transferts UE→US
- **Data Privacy Framework (2023)** : remplace le Privacy Shield, mais contesté
- **RGPD Art. 44-49** : encadrement strict des transferts hors UE

> **Conseil pratique :** Dans vos organisations, maintenez un **registre de localisation des données** (Data Location Registry) qui cartographie chaque catégorie de données avec sa localisation physique, le provider, et la base légale de transfert.

---

# PARTIE 2 — Protection des Données (40 min)

## 5.2 — DLP, tokenisation, anonymisation, pseudonymisation

### Slide 5 : Data Loss Prevention (DLP) dans le Cloud

**DLP = détecter, classifier et protéger les données sensibles contre les fuites**

```
┌─── Sources de données ──────────────────────────┐
│ S3, Azure Blob, GCS, bases de données,          │
│ emails, SaaS apps, endpoints                     │
└──────────────────┬──────────────────────────────┘
                   │
┌──────────────────▼──────────────────────────────┐
│              MOTEUR DLP                          │
│                                                  │
│  Détection par :                                 │
│  • Regex (numéros de carte, IBAN, NIR, emails)  │
│  • Machine Learning (contexte, classification)   │
│  • Fingerprinting (documents sensibles connus)   │
│  • Exact Data Matching (hash de valeurs connues) │
│  • OCR (images contenant du texte)               │
└──────────────────┬──────────────────────────────┘
                   │
┌──────────────────▼──────────────────────────────┐
│              ACTIONS                              │
│  • Alerter (notification au SOC)                 │
│  • Bloquer (empêcher le transfert)               │
│  • Chiffrer (protection automatique)             │
│  • Masquer (redaction dans les logs/API)         │
│  • Quarantaine (isolation pour revue)            │
└─────────────────────────────────────────────────┘
```

**Solutions DLP Cloud :**
| Provider | Service | Capacités |
|----------|---------|-----------|
| AWS | **Macie** | S3 uniquement, détection PII, ML-based |
| Azure | **Purview DLP** | Multi-source (O365, endpoint, Cloud), 300+ types de données sensibles |
| GCP | **Cloud DLP** | API universelle, 150+ détecteurs, dé-identification intégrée |

**Exemple GCP Cloud DLP — Détection et masquage :**
```json
// Requête DLP API
{
  "item": {
    "value": "Le patient Jean Dupont (NIR: 1 85 12 75 108 041 23) 
              a une carte bancaire 4532-1234-5678-9012"
  },
  "inspectConfig": {
    "infoTypes": [
      {"name": "FRANCE_NIR"},
      {"name": "CREDIT_CARD_NUMBER"},
      {"name": "PERSON_NAME"}
    ],
    "minLikelihood": "LIKELY"
  },
  "deidentifyConfig": {
    "infoTypeTransformations": {
      "transformations": [
        {
          "infoTypes": [{"name": "CREDIT_CARD_NUMBER"}],
          "primitiveTransformation": {
            "replaceConfig": {
              "newValue": {"stringValue": "[CARTE_MASQUÉE]"}
            }
          }
        }
      ]
    }
  }
}

// Résultat :
// "Le patient [PERSONNE] (NIR: [NIR_MASQUÉ]) 
//  a une carte bancaire [CARTE_MASQUÉE]"
```

### Slide 6 : Techniques de protection des données

**Comparaison des techniques :**

| Technique | Principe | Réversible ? | RGPD-compliant ? | Performance |
|-----------|----------|-------------|-------------------|-------------|
| **Chiffrement** | Transformation mathématique avec clé | Oui (avec clé) | Pseudonymisation | Impact modéré |
| **Tokenisation** | Remplacement par un jeton sans relation | Oui (avec vault) | Pseudonymisation | Impact faible |
| **Pseudonymisation** | Remplacement des identifiants directs | Oui (avec mapping) | Oui (RGPD Art. 4) | Variable |
| **Anonymisation** | Suppression irréversible des identifiants | **Non** | **Données hors scope RGPD** | Variable |
| **Masquage statique** | Remplacement permanent dans une copie | Non | Dépend | Impact au copy |
| **Masquage dynamique** | Masquage à la volée selon le rôle | Oui (accès = rôle) | Pseudonymisation | Impact à la query |

### Slide 7 : Tokenisation — En détail
```
Données originales          Token Vault              Données tokenisées
┌──────────────────┐       ┌──────────────┐         ┌──────────────────┐
│ Nom: Jean Dupont │──────→│ tok_abc123   │         │ Nom: tok_abc123  │
│ CB: 4532-1234... │──────→│ tok_def456   │         │ CB: tok_def456   │
│ Email: jean@...  │──────→│ tok_ghi789   │         │ Email: tok_ghi789│
└──────────────────┘       └──────────────┘         └──────────────────┘

Le token n'a AUCUNE relation mathématique avec la donnée originale
→ Même en volant le token, impossible de retrouver la donnée
→ Seul le Token Vault permet la dé-tokenisation
```

**Use case principal :** Conformité PCI DSS
- Les numéros de carte sont tokenisés dès réception
- Seul le processeur de paiement accède aux vrais numéros
- Le reste du SI travaille avec des tokens → hors scope PCI DSS

### Slide 8 : Anonymisation vs Pseudonymisation — La distinction RGPD

**Pseudonymisation (RGPD Art. 4(5)) :**
> "Le traitement de données à caractère personnel de telle façon que celles-ci ne puissent plus être attribuées à une personne concernée précise sans avoir recours à des informations supplémentaires."
- Les données restent des données personnelles au sens du RGPD
- Le mapping de ré-identification doit être protégé séparément
- Mesure de sécurité recommandée mais ne sort pas du scope RGPD

**Anonymisation (Avis WP29 05/2014) :**
> "Le résultat du traitement de données personnelles afin d'empêcher, de façon irréversible, l'identification."
- Si correctement réalisée, les données ne sont plus personnelles
- Sort du scope RGPD
- Mais ATTENTION : la ré-identification est souvent plus facile qu'on ne le croit

**Techniques d'anonymisation :**
1. **Généralisation** : âge exact → tranche d'âge, adresse → département
2. **Suppression** : retirer les identifiants directs
3. **Perturbation** : ajouter du bruit statistique
4. **K-anonymité** : chaque combinaison de quasi-identifiants correspond à au moins k individus
5. **L-diversité** : au sein de chaque groupe k-anonyme, au moins l valeurs distinctes pour l'attribut sensible
6. **Differential Privacy** : garantie mathématique que la présence d'un individu ne modifie pas significativement le résultat

> **Mise en garde :** Des chercheurs ont démontré que 87% de la population américaine est identifiable avec seulement 3 attributs : date de naissance, sexe, code postal. L'anonymisation est un art difficile — ne la sous-estimez pas.

---

# PARTIE 3 — Conformité Réglementaire Cloud (50 min)

## 5.3 — RGPD, NIS2, DORA, SecNumCloud, EUCS

### Slide 9 : Panorama réglementaire européen 2025-2026
```
┌─────────────────────────────────────────────────────────────────────────┐
│                    RÉGLEMENTATIONS EUROPÉENNES                          │
│                                                                         │
│  ┌── Protection des données ──┐  ┌── Cybersécurité ────────────────┐  │
│  │ • RGPD (2018)              │  │ • NIS2 (oct 2024)               │  │
│  │ • ePrivacy (en cours)      │  │ • Cyber Resilience Act (2027)   │  │
│  └────────────────────────────┘  │ • Cyber Solidarity Act          │  │
│                                   └─────────────────────────────────┘  │
│  ┌── Secteur financier ───────┐  ┌── Cloud spécifique ─────────────┐  │
│  │ • DORA (jan 2025)          │  │ • EUCS (schéma en cours)        │  │
│  │ • PCI DSS v4.0             │  │ • SecNumCloud (France)          │  │
│  └────────────────────────────┘  │ • C5 (Allemagne)                │  │
│                                   │ • ENS (Espagne)                 │  │
│  ┌── IA ──────────────────────┐  └─────────────────────────────────┘  │
│  │ • AI Act (2025-2026)       │                                       │
│  │ • AI Liability Directive   │                                       │
│  └────────────────────────────┘                                       │
└─────────────────────────────────────────────────────────────────────────┘
```

### Slide 10 : RGPD et Cloud — Obligations clés

**Les 6 bases légales du traitement (Art. 6) :**
1. **Consentement** de la personne concernée
2. **Exécution d'un contrat**
3. **Obligation légale**
4. **Intérêts vitaux**
5. **Mission d'intérêt public**
6. **Intérêts légitimes** (balance avec les droits de la personne)

**Obligations spécifiques en contexte Cloud :**

| Obligation RGPD | Implication Cloud |
|-----------------|-------------------|
| **Art. 28 — Sous-traitant** | Contrat obligatoire avec le Cloud provider (Data Processing Agreement — DPA) |
| **Art. 30 — Registre des traitements** | Inclure tous les traitements Cloud, localisation, sous-traitants |
| **Art. 32 — Sécurité** | Mesures techniques et organisationnelles "appropriées" |
| **Art. 33-34 — Notification de breach** | 72h pour notifier l'autorité (CNIL), sans délai si risque élevé pour les personnes |
| **Art. 35 — AIPD** | Analyse d'impact obligatoire pour les traitements à risque élevé |
| **Art. 44-49 — Transferts internationaux** | Base légale pour tout transfert hors UE (CCT, décision d'adéquation, BCR) |

**Checklist RGPD pour un projet Cloud :**
- [ ] DPA signé avec le Cloud provider
- [ ] Registre des traitements mis à jour
- [ ] AIPD réalisée si nécessaire
- [ ] Localisation des données documentée
- [ ] Base légale pour les transferts hors UE
- [ ] Sous-traitants du provider identifiés et approuvés
- [ ] Procédure de notification de breach en place
- [ ] Droits des personnes (accès, rectification, suppression, portabilité) techniquement réalisables
- [ ] Chiffrement en transit et au repos
- [ ] Logs d'accès pour démontrer la traçabilité

### Slide 11 : NIS2 — La nouvelle donne cybersécurité en Europe

**NIS2 (Network and Information Security Directive 2) — applicable octobre 2024 :**

**Qui est concerné ?**
- **Entités essentielles** : énergie, transport, santé, eau, infrastructure numérique, espace, administration publique, finance
- **Entités importantes** : services postaux, gestion des déchets, chimie, alimentation, fabrication, recherche, services numériques

**Seuils :** Entreprises de > 50 employés OU > 10M€ de CA dans les secteurs concernés

**Obligations clés :**
1. **Gouvernance** : la direction est responsable et doit être formée
2. **Gestion des risques** : analyse de risques, politiques de sécurité, plan de continuité
3. **Supply chain** : évaluation des risques fournisseurs (dont Cloud providers)
4. **Notification d'incidents** : alerte préliminaire en 24h, notification complète en 72h
5. **Mesures techniques** : chiffrement, gestion des vulnérabilités, contrôle d'accès, MFA
6. **Coopération** : partage d'informations sur les menaces

**Sanctions :** Jusqu'à 10M€ ou 2% du CA mondial pour les entités essentielles

> **Point important pour les professionnels :** NIS2 rend les **dirigeants personnellement responsables** de la cybersécurité. Ce n'est plus un sujet uniquement technique — c'est un sujet de direction générale.

### Slide 12 : DORA — Résilience numérique du secteur financier

**DORA (Digital Operational Resilience Act) — applicable janvier 2025 :**

**Qui est concerné ?**
- Banques, assurances, sociétés de gestion, plateformes de trading
- Prestataires de services de paiement
- Prestataires de services sur crypto-actifs
- **Et leurs fournisseurs ICT critiques (dont les Cloud providers)**

**5 piliers de DORA :**
```
1. Gestion des risques ICT
   └── Framework de gestion des risques, responsabilité du board
   
2. Gestion des incidents ICT
   └── Classification, notification (4h pour les incidents majeurs), 
       root cause analysis

3. Tests de résilience
   └── Tests réguliers, Threat-Led Penetration Testing (TLPT)
       pour les entités significatives

4. Gestion des risques tiers ICT
   └── Due diligence des Cloud providers, clauses contractuelles
       obligatoires, stratégie de sortie, registre des contrats

5. Partage d'informations
   └── Échange de threat intelligence entre entités financières
```

**Clauses contractuelles obligatoires avec les Cloud providers (Art. 30) :**
- Description précise des services et des SLA
- Localisation des données et notification en cas de changement
- Droit d'audit et d'inspection
- Assistance en cas d'incident
- Stratégie de sortie et portabilité des données
- Conditions de sous-traitance

### Slide 13 : SecNumCloud et Cloud de confiance (France)

**SecNumCloud — Qualification ANSSI pour les services Cloud :**

**Historique :**
- SecNumCloud v3.1 (2016) → basé sur ISO 27001 + exigences ANSSI
- SecNumCloud v3.2 (2022) → ajout de critères de **souveraineté** (protection contre les lois extraterritoriales)

**Exigences clés v3.2 :**
1. **Localisation** : données et traitements exclusivement en UE
2. **Droit applicable** : droit européen uniquement
3. **Protection extraterritoriale** : le provider ne doit pas être soumis à des lois non-européennes (CLOUD Act, FISA)
4. **Actionnariat** : pas de contrôle par une entité non-européenne
5. **Technique** : basé sur ISO 27001 + exigences renforcées (chiffrement, cloisonnement, etc.)

**Providers qualifiés SecNumCloud (exemples) :**
- **OVHcloud** (IaaS)
- **Outscale** (IaaS — filiale Dassault Systèmes)
- **Oodrive** (SaaS — collaboration)
- **S3NS** (partenariat Google Cloud — en cours de qualification)
- **Bleu** (partenariat Microsoft — en cours de qualification)

**Le débat Cloud de confiance :**
```
Option 1 : Cloud souverain pur
├── Provider 100% européen
├── Pas de risque extraterritorial
└── Mais : écart fonctionnel avec les hyperscalers

Option 2 : Cloud de confiance (licences sous contrôle européen)
├── Technologies US sous licence d'un opérateur européen
├── Opéré par une entité européenne
├── Données sous droit européen
└── Mais : dépendance technologique, questions sur la pérennité

Option 3 : Hyperscaler avec contrôles compensatoires
├── AWS/Azure/GCP avec chiffrement client-side
├── HYOK (Hold Your Own Key)
├── Confidential Computing
└── Mais : le provider peut-il techniquement accéder aux données ?
```

### Slide 14 : EUCS — Le futur schéma européen de certification Cloud

**EUCS (European Cybersecurity Certification Scheme for Cloud Services) :**
- En développement par l'ENISA
- 3 niveaux : Basic, Substantial, High
- Le niveau "High" est le plus débattu :
  - Exigences de souveraineté ? (France pousse pour, d'autres pays contre)
  - Impact sur les hyperscalers US ?
  - Calendrier incertain

**Comparaison des schémas nationaux :**
| Pays | Schéma | Niveaux | Souveraineté ? |
|------|--------|---------|----------------|
| France | SecNumCloud | 1 niveau (élevé) | **Oui** (v3.2) |
| Allemagne | C5 | 2 niveaux (Basic, High) | Non |
| Espagne | ENS | 3 niveaux (Bajo, Medio, Alto) | Non |
| UE | EUCS (futur) | 3 niveaux | Débat en cours |

## 5.4 — Audit et certification Cloud

### Slide 15 : SOC 2 — Le standard de facto pour les services Cloud

**SOC 2 (Service Organization Control 2) :**
- Développé par l'AICPA (American Institute of CPAs)
- Évalue les contrôles sur 5 critères (Trust Service Criteria) :
  1. **Sécurité** (obligatoire) — protection contre les accès non autorisés
  2. **Disponibilité** — le service est opérationnel comme prévu
  3. **Intégrité du traitement** — les traitements sont complets et exacts
  4. **Confidentialité** — les données confidentielles sont protégées
  5. **Privacy** — les données personnelles sont gérées conformément aux engagements

**Types de rapports :**
- **SOC 2 Type I** : évaluation à un instant T (design des contrôles)
- **SOC 2 Type II** : évaluation sur une période (6-12 mois) — fonctionnement effectif des contrôles

> **Conseil aux professionnels :** Quand vous évaluez un Cloud provider, demandez toujours le **SOC 2 Type II** — le Type I ne prouve que le design, pas l'efficacité réelle des contrôles.

### Slide 16 : Évaluation des risques tiers Cloud

**Framework d'évaluation d'un Cloud provider :**
```
1. AVANT LE CONTRAT (Due Diligence)
├── Certifications : ISO 27001, SOC 2, SecNumCloud, C5
├── Questionnaire sécurité (SIG, CAIQ)
├── Localisation des données et sous-traitants
├── Historique d'incidents
├── Solidité financière
└── Références clients similaires

2. CLAUSES CONTRACTUELLES
├── SLA sécurité (disponibilité, temps de réponse incident)
├── DPA (RGPD)
├── Droit d'audit
├── Notification de breach (délai)
├── Clause de réversibilité et portabilité
├── Conditions de sous-traitance (approbation préalable)
└── Responsabilités en cas d'incident

3. PENDANT LE CONTRAT (Monitoring continu)
├── Revue annuelle des certifications
├── Suivi des incidents provider
├── Tests de réversibilité
├── Audit (exercice du droit contractuel)
└── Monitoring de la conformité continue

4. FIN DE CONTRAT (Réversibilité)
├── Récupération des données
├── Certification de suppression
├── Transition vers un nouveau provider
└── Vérification post-migration
```

### Slide 17 : CSA STAR — Évaluation spécifique Cloud

**CSA STAR (Security Trust Assurance and Risk) :**
```
Niveau 1 : Self-Assessment
├── Le provider remplit le CAIQ (Consensus Assessments Initiative Questionnaire)
├── Publication sur le CSA STAR Registry
└── Gratuit, déclaratif

Niveau 2 : Third-Party Audit
├── Audit par un tiers indépendant
├── Basé sur le CSA CCM + ISO 27001 ou SOC 2
└── Certification ou attestation

Niveau 3 : Continuous Monitoring
├── Monitoring continu des contrôles
├── Transparence en temps réel
└── En développement
```

---

# PARTIE 4 — Atelier Pratique (30 min)

## Atelier : Évaluation de conformité RGPD d'une architecture Cloud multi-tenant

### Scénario

**Votre entreprise "HealthData SAS" développe une plateforme de suivi médical pour des cliniques en France et en Belgique.**

**Architecture actuelle :**
```
Frontend : React SPA hébergé sur Vercel (CDN global, entreprise US)
Backend API : Node.js sur AWS ECS (eu-west-3, Paris)
Base de données : AWS RDS PostgreSQL (eu-west-3)
Stockage fichiers : AWS S3 (eu-west-3)
Authentification : Auth0 (SaaS US, données en UE)
Emails transactionnels : SendGrid (SaaS US)
Analytics : Google Analytics 4 (SaaS US)
Monitoring : Datadog (SaaS US, données en UE)
CI/CD : GitHub Actions (SaaS US)
Backup : AWS S3 Cross-Region Replication → eu-west-1 (Irlande)
```

**Données traitées :**
- Données de santé des patients (nom, prénom, date de naissance, diagnostics, traitements, résultats d'analyses)
- Données des praticiens (identité, spécialité, identifiant RPPS)
- Logs d'accès et d'audit

### Questions pour les groupes (15 min)

**Groupe 1 — Analyse RGPD :**
1. Identifiez les rôles : qui est responsable de traitement ? Sous-traitant ?
2. Quelle base légale pour le traitement de données de santé ?
3. Une AIPD est-elle nécessaire ? Pourquoi ?
4. Quels problèmes posent les transferts de données vers les US ?
5. Listez tous les DPA nécessaires

**Groupe 2 — Analyse technique :**
1. Identifiez les risques de sécurité de cette architecture
2. Quels services posent un problème de localisation des données ?
3. Proposez des alternatives conformes pour les services problématiques
4. Comment assurer le droit à l'effacement techniquement ?
5. Comment gérer le consentement et sa révocation ?

**Groupe 3 — Recommandations :**
1. Proposez une architecture cible conforme RGPD et HDS
2. Quelles certifications HealthData SAS doit-elle obtenir ?
3. Proposez un plan de mise en conformité en 3 phases
4. Comment documenter la conformité pour un audit ?
5. Quels sont les risques résiduels acceptables ?

### Éléments de correction

**Rôles RGPD :**
- **Responsable de traitement** : Les cliniques (elles décident des finalités)
- **Sous-traitant** : HealthData SAS (traite les données pour le compte des cliniques)
- **Sous-traitants ultérieurs** : AWS, Vercel, Auth0, SendGrid, Datadog, Google

**Problèmes identifiés :**
| Service | Problème | Risque | Remediation |
|---------|----------|--------|-------------|
| Vercel | CDN global, entreprise US | Transfert hors UE non contrôlé | Migrer vers CloudFront (EU-only) ou un CDN EU |
| Google Analytics | Transfert vers US, décisions CNIL | Non conforme RGPD | Remplacer par Matomo (self-hosted) ou Plausible |
| SendGrid | Données en transit via US | Transfert hors UE | Migrer vers Brevo (ex-Sendinblue, France) ou AWS SES |
| Auth0 | Données en UE mais entreprise US (Okta) | CLOUD Act applicable | Évaluer les risques, CCT, ou migrer vers Keycloak |
| GitHub Actions | Code source + secrets CI | Code source hors UE | Acceptable avec chiffrement, ou migrer vers GitLab (EU) |

**Certification obligatoire :** **HDS (Hébergement de Données de Santé)** — obligatoire en France pour l'hébergement de données de santé pour le compte d'un tiers (Art. L.1111-8 du Code de la Santé Publique)

**Architecture cible recommandée :**
```
Frontend : CloudFront (EU-only config) + S3 Static Hosting
Backend : AWS ECS sur Fargate (eu-west-3) — provider certifié HDS
Base de données : RDS PostgreSQL (eu-west-3), chiffrement KMS CMK
Stockage : S3 eu-west-3, SSE-KMS, versioning, Object Lock
Auth : Keycloak self-hosted sur ECS (ou Auth0 avec analyse de risques)
Emails : AWS SES (eu-west-1) ou Brevo
Analytics : Matomo self-hosted
Monitoring : Elastic Cloud (déploiement EU) ou Datadog (région EU, DPA)
CI/CD : GitLab CI (EU) ou GitHub Actions (avec analyse de risques)
Backup : S3 eu-central-1 (Francfort), chiffrement CMK séparée
WAF + DDoS : AWS Shield + WAF
Logs : CloudWatch + S3 archivage chiffré (rétention 12 mois min)
```

---

# Ressources complémentaires
- **CNIL — Guide sous-traitant** : cnil.fr
- **Guide pratique RGPD et Cloud** : CNIL + AFNOR
- **ENISA — Cloud Security Guide for SMEs**
- **CSA STAR Registry** : cloudsecurityalliance.org/star
- **NIS2 Directive** : texte officiel EUR-Lex
- **DORA** : texte officiel EUR-Lex
- **SecNumCloud** : ssi.gouv.fr/entreprise/qualifications

---

# Devoir pour la prochaine séance
- Cartographier les flux de données Cloud de votre organisation (anonymisée) et identifier les transferts hors UE
- Évaluer la conformité d'un de vos providers Cloud en utilisant le questionnaire CAIQ du CSA
- Lire les guidelines CNIL sur l'utilisation du Cloud computing
