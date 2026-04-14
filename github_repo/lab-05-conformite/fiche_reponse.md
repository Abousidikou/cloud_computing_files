# FICHE DE RÉPONSE — LAB 05 : AUDIT DE CONFORMITÉ RGPD
## À remplir par chaque groupe

**Nom du groupe :** ___________
**Membres :** ___________
**Date :** ___________

---

## 1. REGISTRE DES TRAITEMENTS (Art. 30 RGPD)

| # | Finalité du traitement | Catégories de données | Catégories de personnes | Base légale | Durée de conservation | Destinataires / Transferts hors UE |
|---|------------------------|-----------------------|------------------------|-------------|----------------------|-----------------------------------|
| 1 | Suivi médical | | | | | |
| 2 | Facturation | | | | | |
| 3 | Support client | | | | | |
| 4 | Analyse d'audience | | | | | |
| 5 | Monitoring technique | | | | | |

**Questions :**

**Q1 : Le consentement est-il une base légale appropriée pour le traitement de données de santé dans ce contexte ? Pourquoi ?**
```
Réponse :


```

**Q2 : Quelle base légale alternative serait plus robuste pour le suivi médical ?**
```
Réponse :


```

**Q3 : Quels traitements nécessitent une base légale renforcée au titre de l'Art. 9 ?**
```
Réponse :


```

---

## 2. ANALYSE DES TRANSFERTS HORS UE

### 2a. Cartographie des transferts

| Service tiers | Localisation | Données transférées | Mécanisme de transfert en place | Conforme ? (O/N/P) | Justification |
|---------------|-------------|---------------------|-------------------------------|---------------------|---------------|
| Stripe | US | | | | |
| SendGrid | US | | | | |
| Google Analytics | US | | | | |
| Sentry | US | | | | |
| Intercom | US | | | | |

**Statuts : O = Oui / N = Non / P = Partiellement**

### 2b. Questions d'analyse

**Q1 : Quel mécanisme juridique remplace le Privacy Shield depuis Schrems II (2020) ?**
```
Réponse :


```

**Q2 : Le Data Privacy Framework (DPF) de 2023 est-il suffisant seul ? Quelles mesures supplémentaires ?**
```
Réponse :


```

**Q3 : Google Analytics — pourquoi plusieurs CNIL européennes l'ont déclaré non conforme ? Quelle alternative ?**
```
Réponse :


```

**Q4 : Sentry capture des PII dans les stack traces. Comment traiter ce risque ?**
```
Réponse :


```

---

## 3. GRILLE D'AUDIT

Évaluez chaque point. Statuts : ✅ Conforme | ⚠️ Partiel | ❌ Non conforme | ❓ Info insuffisante

| # | Exigence | Référence | Statut | Observation / Non-conformité |
|---|----------|-----------|--------|------------------------------|
| 1 | DPO désigné | Art. 37 RGPD | | |
| 2 | Registre des traitements formalisé | Art. 30 RGPD | | |
| 3 | Analyse d'impact (PIA/AIPD) réalisée | Art. 35 RGPD | | |
| 4 | Chiffrement des données sensibles dans S3 | Art. 32 / ISO 27018 A.10 | | |
| 5 | Chiffrement des logs CloudWatch | Art. 32 / ISO 27017 | | |
| 6 | Politique de rétention définie par finalité | Art. 5(1)(e) RGPD | | |
| 7 | Droit d'accès automatisé et dans les délais (1 mois) | Art. 15 RGPD | | |
| 8 | Droit à l'effacement effectif (suppression réelle) | Art. 17 RGPD | | |
| 9 | Portabilité des données implémentée | Art. 20 RGPD | | |
| 10 | Procédure de notification de breach (72h) | Art. 33 RGPD | | |
| 11 | DPA/clauses contractuelles avec TOUS les sous-traitants | Art. 28 RGPD | | |
| 12 | Transferts hors UE encadrés juridiquement | Art. 44-49 RGPD | | |
| 13 | Consentement explicite pour données de santé | Art. 9(2)(a) RGPD | | |
| 14 | Journalisation des accès aux données sensibles | ISO 27018 A.12.4 | | |
| 15 | Séparation des environnements (prod/staging) | ISO 27017 CLD.12.1.5 | | |
| 16 | MFA obligatoire pour les utilisateurs | Art. 32 / Mesures techniques | | |
| 17 | SSL/TLS imposé pour la connexion BDD | Art. 32 / Chiffrement in-transit | | |
| 18 | Formation RGPD du personnel | Art. 39 RGPD | | |
| 19 | Incident S3 de 2024 notifié à la CNIL | Art. 33 RGPD | | |
| 20 | Images conteneurs scannées (vulnérabilités) | ISO 27017 / Bonnes pratiques | | |

---

## 4. TOP 5 DES NON-CONFORMITÉS CRITIQUES

Classez par risque (impact × probabilité de contrôle CNIL) :

### Non-conformité 1 (la plus critique) :
- **Exigence violée :**
- **Article RGPD :**
- **Constat :**
- **Risque pour les personnes :**
- **Sanction potentielle :**
- **Remédiation prioritaire :**
- **Délai recommandé :**

### Non-conformité 2 :
- **Exigence violée :**
- **Article RGPD :**
- **Constat :**
- **Risque pour les personnes :**
- **Sanction potentielle :**
- **Remédiation prioritaire :**
- **Délai recommandé :**

### Non-conformité 3 :
- **Exigence violée :**
- **Article RGPD :**
- **Constat :**
- **Risque pour les personnes :**
- **Sanction potentielle :**
- **Remédiation prioritaire :**
- **Délai recommandé :**

### Non-conformité 4 :
- **Exigence violée :**
- **Article RGPD :**
- **Constat :**
- **Risque pour les personnes :**
- **Sanction potentielle :**
- **Remédiation prioritaire :**
- **Délai recommandé :**

### Non-conformité 5 :
- **Exigence violée :**
- **Article RGPD :**
- **Constat :**
- **Risque pour les personnes :**
- **Sanction potentielle :**
- **Remédiation prioritaire :**
- **Délai recommandé :**

---

## 5. RAPPORT D'AUDIT SYNTHÉTIQUE

```
╔══════════════════════════════════════════════════════════════╗
║          RAPPORT D'AUDIT DE CONFORMITÉ RGPD                  ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  Client :    HealthTrack SAS                                 ║
║  Date :      ___________                                     ║
║  Auditeur :  ___________                                     ║
║                                                              ║
║  1. PÉRIMÈTRE                                                ║
║  ____________________________________________________________║
║  ____________________________________________________________║
║                                                              ║
║  2. SYNTHÈSE                                                 ║
║  Non-conformités critiques :  ___ / 20                       ║
║  Non-conformités majeures :   ___ / 20                       ║
║  Points d'attention :         ___ / 20                       ║
║  Conformes :                  ___ / 20                       ║
║  Score global :               ___ / 100                      ║
║                                                              ║
║  3. NON-CONFORMITÉS CRITIQUES (corriger sous 30 jours)       ║
║  a. ________________________________________________________║
║  b. ________________________________________________________║
║  c. ________________________________________________________║
║                                                              ║
║  4. ACTIONS PRIORITAIRES (corriger sous 90 jours)            ║
║  a. ________________________________________________________║
║  b. ________________________________________________________║
║  c. ________________________________________________________║
║                                                              ║
║  5. RECOMMANDATIONS STRATÉGIQUES                             ║
║  a. ________________________________________________________║
║  b. ________________________________________________________║
║  c. ________________________________________________________║
║                                                              ║
║  6. MAPPING ISO 27018 — CONTRÔLES MANQUANTS                 ║
║  ____________________________________________________________║
║  ____________________________________________________________║
║  ____________________________________________________________║
║                                                              ║
║  7. CONCLUSION                                               ║
║  ____________________________________________________________║
║  ____________________________________________________________║
║  ____________________________________________________________║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
```

---

## 6. BONUS — ANALYSE DE L'INCIDENT S3 DE 2024

L'entreprise a subi une exposition de bucket S3 en août 2024 (200 documents médicaux pendant 48h).

| Question | Réponse |
|----------|---------|
| Cet incident constitue-t-il une violation de données au sens de l'Art. 4(12) RGPD ? | |
| Devait-il être notifié à la CNIL (Art. 33) ? Justifiez. | |
| Devait-il être notifié aux personnes concernées (Art. 34) ? Justifiez. | |
| Quel est le délai de notification applicable ? | |
| Le fait de ne pas avoir notifié constitue-t-il une infraction ? Sanction ? | |
| Quelles mesures techniques auraient empêché cet incident ? | |
