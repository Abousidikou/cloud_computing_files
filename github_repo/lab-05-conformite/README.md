# Lab 05 — Audit de Conformité RGPD d'une Architecture Cloud

## Objectif
Réaliser un audit de conformité RGPD/ISO 27018 d'une architecture Cloud fictive,
identifier les non-conformités, et produire un rapport avec des remédiations.

## Contexte
Vous êtes consultant sécurité mandaté par **HealthTrack SAS**, une entreprise française
qui développe une application de suivi médical. L'entreprise vient de migrer sur AWS
et vous demande un audit de conformité avant la mise en production.

## Durée
45 minutes d'exercice + 15 minutes de restitution

---

## Dossier de l'entreprise

### Architecture déployée

```
                        ┌──────────────────────────────────────┐
                        │            INTERNET                   │
                        └──────────────┬───────────────────────┘
                                       │
                              ┌────────▼────────┐
                              │   CloudFront     │
                              │   (CDN global)   │
                              └────────┬────────┘
                                       │
                    ┌──────────────────▼──────────────────┐
                    │         VPC — eu-west-1 (Irlande)    │
                    │                                      │
                    │  ┌─────────────┐  ┌──────────────┐  │
                    │  │ Subnet pub  │  │ Subnet pub   │  │
                    │  │ ALB         │  │ Bastion EC2  │  │
                    │  └──────┬──────┘  └──────────────┘  │
                    │         │                            │
                    │  ┌──────▼──────┐  ┌──────────────┐  │
                    │  │ Subnet priv │  │ Subnet priv  │  │
                    │  │ ECS Fargate │  │ RDS MySQL    │  │
                    │  │ (API)       │  │ (données)    │  │
                    │  └─────────────┘  └──────────────┘  │
                    │                                      │
                    └──────────────────────────────────────┘
                                       │
                    ┌──────────────────▼──────────────────┐
                    │         Services additionnels        │
                    │                                      │
                    │  S3 (stockage documents patients)    │
                    │  Cognito (authentification)          │
                    │  SES (envoi emails)                  │
                    │  CloudWatch (logs)                   │
                    │  SNS (notifications push)            │
                    └──────────────────────────────────────┘

        Services tiers :
        - Stripe (paiement) — US
        - SendGrid (emails transactionnels) — US
        - Google Analytics — US
        - Sentry (monitoring erreurs) — US
        - Intercom (support client) — US
```

### Données traitées

| Type de donnée | Catégorie RGPD | Stockage | Chiffrement |
|----------------|----------------|----------|-------------|
| Nom, prénom, email | Données personnelles | RDS MySQL | Chiffrement at-rest (AES-256) |
| Date de naissance | Données personnelles | RDS MySQL | Chiffrement at-rest |
| Données de santé (symptômes, traitements) | **Données sensibles (Art. 9)** | RDS MySQL | Chiffrement at-rest |
| Documents médicaux (ordonnances, résultats) | **Données sensibles (Art. 9)** | S3 | **Non chiffré** |
| Adresse IP, cookies | Données personnelles | CloudWatch Logs | Non chiffré |
| Données de paiement | Données personnelles | Stripe (externe) | Tokenisé par Stripe |

### Informations organisationnelles

- **Siège social :** Paris, France
- **Employés :** 25 personnes (5 développeurs, 2 ops, 1 RSSI à temps partiel)
- **DPO :** Non désigné
- **Registre des traitements :** Non formalisé
- **PIA (Analyse d'impact) :** Non réalisée
- **Sous-traitants :** Pas de clauses contractuelles spécifiques Cloud
- **Politique de rétention :** Données conservées indéfiniment
- **Procédure de droit d'accès/suppression :** Manuelle, par email au support
- **Notification de breach :** Pas de procédure formalisée
- **Base légale du traitement :** Consentement via case à cocher à l'inscription

---

## Exercice 1 — Inventaire des traitements (10 min)

Complétez le registre des traitements (Art. 30 RGPD) :

| # | Finalité du traitement | Catégories de données | Base légale | Durée de conservation | Destinataires / Transferts |
|---|------------------------|-----------------------|-------------|----------------------|---------------------------|
| 1 | Suivi médical des patients | | | | |
| 2 | Facturation et paiement | | | | |
| 3 | Support client | | | | |
| 4 | Analyse d'audience | | | | |
| 5 | Monitoring technique | | | | |

**Questions :**
1. Le consentement est-il une base légale appropriée pour un service de santé ? Quelle alternative serait plus robuste ?
2. Identifiez les traitements qui nécessitent une base légale renforcée (Art. 9 — données sensibles).

---

## Exercice 2 — Analyse des transferts hors UE (10 min)

### 2a. Cartographie des transferts

| Service tiers | Localisation | Données transférées | Mécanisme de transfert | Conforme ? |
|---------------|-------------|---------------------|----------------------|------------|
| AWS (Irlande) | UE | Toutes | — | |
| Stripe | US | Données paiement | ? | |
| SendGrid | US | Emails, noms | ? | |
| Google Analytics | US | IP, comportement | ? | |
| Sentry | US | Logs applicatifs (peuvent contenir des PII) | ? | |
| Intercom | US | Nom, email, conversations | ? | |

### 2b. Questions d'analyse

1. Depuis l'invalidation du Privacy Shield (Schrems II, 2020), quel mécanisme juridique permet les transferts UE → US ?
2. Le Data Privacy Framework (DPF) de 2023 est-il suffisant ? Quelles garanties supplémentaires recommandez-vous ?
3. Google Analytics a été déclaré non conforme par plusieurs CNIL européennes. Quelle alternative conforme proposez-vous ?
4. Sentry capture des stack traces qui peuvent contenir des données personnelles (emails dans les logs d'erreur). Comment gérer ce risque ?

---

## Exercice 3 — Audit technique et organisationnel (15 min)

### 3a. Grille d'audit

Évaluez chaque point et attribuez un statut :

| # | Exigence | Référence | Statut | Observation / Non-conformité |
|---|----------|-----------|--------|------------------------------|
| 1 | DPO désigné | Art. 37 RGPD | ⬜ | |
| 2 | Registre des traitements | Art. 30 RGPD | ⬜ | |
| 3 | Analyse d'impact (PIA) | Art. 35 RGPD | ⬜ | |
| 4 | Chiffrement des données sensibles (S3) | Art. 32 / ISO 27018 A.10 | ⬜ | |
| 5 | Chiffrement des logs (CloudWatch) | Art. 32 / ISO 27017 | ⬜ | |
| 6 | Politique de rétention définie | Art. 5(1)(e) RGPD | ⬜ | |
| 7 | Droit d'accès automatisé | Art. 15 RGPD | ⬜ | |
| 8 | Droit à l'effacement | Art. 17 RGPD | ⬜ | |
| 9 | Portabilité des données | Art. 20 RGPD | ⬜ | |
| 10 | Notification de breach (72h) | Art. 33 RGPD | ⬜ | |
| 11 | Clauses contractuelles sous-traitants | Art. 28 RGPD | ⬜ | |
| 12 | Transferts hors UE encadrés | Art. 44-49 RGPD | ⬜ | |
| 13 | Consentement explicite données santé | Art. 9(2)(a) RGPD | ⬜ | |
| 14 | Journalisation des accès aux données | ISO 27018 A.12.4 | ⬜ | |
| 15 | Séparation des environnements | ISO 27017 CLD.12.1.5 | ⬜ | |

**Statuts possibles :** ✅ Conforme | ⚠️ Partiel | ❌ Non conforme | ❓ Information insuffisante

### 3b. Identification des 5 non-conformités critiques

Classez les non-conformités par risque (impact × probabilité de contrôle CNIL) :

| # | Non-conformité | Article RGPD | Risque | Sanction potentielle | Remédiation prioritaire |
|---|---------------|-------------|--------|---------------------|------------------------|
| 1 | | | | | |
| 2 | | | | | |
| 3 | | | | | |
| 4 | | | | | |
| 5 | | | | | |

---

## Exercice 4 — Rapport d'audit et plan d'action (10 min)

Rédigez une synthèse d'une page maximum :

### Modèle de rapport

```
RAPPORT D'AUDIT DE CONFORMITÉ RGPD
Client : HealthTrack SAS
Date : ___________
Auditeur : ___________

1. PÉRIMÈTRE
   - Application de suivi médical hébergée sur AWS (eu-west-1)
   - Données personnelles et données de santé (Art. 9)

2. SYNTHÈSE
   - Nombre de non-conformités critiques : ___
   - Nombre de non-conformités majeures : ___
   - Nombre de points d'attention : ___
   - Niveau de conformité global : ___/100

3. NON-CONFORMITÉS CRITIQUES (à corriger sous 30 jours)
   a. ___
   b. ___
   c. ___

4. ACTIONS PRIORITAIRES (à corriger sous 90 jours)
   a. ___
   b. ___
   c. ___

5. RECOMMANDATIONS
   a. ___
   b. ___
   c. ___

6. MAPPING ISO 27018
   Contrôles applicables non implémentés : ___
```

---

## Corrigé — Points clés attendus

<details>
<summary>Cliquer pour révéler le corrigé</summary>

### Non-conformités critiques

1. **Pas de PIA sur des données de santé** (Art. 35) — Obligatoire pour tout traitement de données Art. 9 à grande échelle. Sanction : jusqu'à 10M€ ou 2% du CA.

2. **Documents médicaux non chiffrés dans S3** (Art. 32) — Des données de santé sans chiffrement constituent une violation des mesures techniques appropriées. Activer SSE-S3 ou SSE-KMS immédiatement.

3. **Pas de DPO désigné** (Art. 37) — Obligatoire car traitement de données de santé à grande échelle. Nommer un DPO interne ou externe.

4. **Transferts US sans garanties suffisantes** (Art. 44-49) — Google Analytics, Sentry, Intercom transfèrent des PII aux US. Remplacer GA par Matomo, auto-héberger Sentry, ou signer des SCC + mesures supplémentaires.

5. **Pas de procédure de notification de breach** (Art. 33) — En cas de fuite, obligation de notifier la CNIL sous 72h. Documenter et tester la procédure.

### Autres non-conformités

- **Rétention indéfinie** → Définir des durées par finalité (ex: 5 ans après fin de relation pour données santé)
- **Consentement par case à cocher insuffisant** pour données Art. 9 → Consentement explicite requis (double opt-in, formulaire dédié)
- **Pas de registre des traitements** → Obligatoire, formaliser immédiatement
- **Droit d'effacement manuel** → Automatiser ou documenter un processus reproductible

### Alternative à Google Analytics (conforme RGPD)
- **Matomo** (auto-hébergé ou Cloud UE)
- **Plausible** (hébergé en UE)
- **Fathom** (option UE disponible)

### Mapping ISO 27018 — Contrôles manquants
- **A.10.1** : Chiffrement des PII → S3 non chiffré
- **A.11.1** : Localisation des données → Services US non encadrés
- **A.12.4** : Journalisation → Logs non protégés
- **A.18.1** : Restitution/suppression → Pas de processus automatisé

</details>

---

## Critères d'évaluation

| Critère | Points |
|---------|--------|
| Registre des traitements complet | /4 |
| Analyse des transferts hors UE | /4 |
| Grille d'audit correctement remplie | /4 |
| Identification des non-conformités critiques | /4 |
| Rapport et plan d'action réaliste | /4 |
