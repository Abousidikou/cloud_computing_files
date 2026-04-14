# GUIDE DE CRÉATION DES SLIDES POWERPOINT
## Structure et contenu pour chaque séance | Master 1 MASSI

---

> **Ce document est un guide de transposition.** Il décrit la structure exacte de chaque slide à créer dans PowerPoint/Google Slides/Keynote, avec les éléments visuels recommandés. Chaque séance est conçue pour ~25-30 slides.

---

# CHARTE GRAPHIQUE RECOMMANDÉE

## Palette de couleurs
```
Fond principal  : #1a1a2e (bleu nuit) ou blanc (#ffffff)
Accent 1        : #0f3460 (bleu profond) — titres
Accent 2        : #e94560 (rouge) — alertes, vulnérabilités, CRITIQUE
Accent 3        : #16c79a (vert) — bonnes pratiques, solutions
Accent 4        : #f5a623 (orange) — avertissements, HAUTE
Texte principal  : #333333 (gris foncé) ou #ffffff (sur fond sombre)
Code            : Fond #f4f4f4, police monospace (Fira Code, JetBrains Mono)
```

## Polices recommandées
- **Titres** : Montserrat Bold ou Inter Bold (32-40pt)
- **Sous-titres** : Montserrat Semi-Bold (24-28pt)
- **Corps** : Inter Regular (18-20pt)
- **Code** : Fira Code ou JetBrains Mono (14-16pt)

## Règles de design
1. **Maximum 6 bullet points par slide**
2. **Un concept par slide** — si vous avez besoin de plus, divisez
3. **Visuels > Texte** — préférer les diagrammes, schémas, tableaux
4. **Code** : maximum 15 lignes par slide, avec coloration syntaxique
5. **Chaque slide de concept doit avoir une slide "Question/Discussion"** suivante pour les professionnels

---

# SÉANCE 1 — Slides détaillées (28 slides)

## Slide 01 : Page de titre
```
SÉCURITÉ DES SYSTÈMES D'INFORMATION 
ET CLOUD COMPUTING

Séance 1/7 — Fondamentaux et Paysage Actuel

Master 1 MASSI
[Nom du professeur]
[Date]
```

## Slide 02 : Objectifs de la séance
```
À l'issue de cette séance, vous serez capables de :

✓ Expliquer les différents modèles de service Cloud et leurs implications sécuritaires
✓ Appliquer le modèle de responsabilité partagée à des cas concrets
✓ Cartographier le paysage des menaces Cloud actuelles (OWASP, CSA, MITRE)
✓ Identifier les cadres de référence applicables (ISO, NIST, CSA)
```
**Visuel :** Icônes pour chaque objectif

## Slide 03 : Agenda
```
PARTIE 1 (45 min) — Évolution du Cloud Computing
PARTIE 2 (45 min) — Panorama des Menaces Cloud
     ☕ Pause (15 min)
PARTIE 3 (30 min) — Cadres de Référence et Normes  
PARTIE 4 (30 min) — Atelier : Analyse d'un incident réel
```

## Slide 04 : Chronologie de l'évolution
**Visuel :** Timeline horizontale avec les dates clés 2006-2026
**Contenu :** Reprendre la chronologie de la séance 1

## Slide 05 : Les modèles de service
**Visuel :** Diagramme en couches (stack) montrant IaaS/PaaS/SaaS/FaaS avec ce que gère le client vs le provider
**Couleurs :** Bleu = provider, Orange = client

## Slide 06 : Les modèles de déploiement
**Visuel :** 4 quadrants : Public, Privé, Hybride, Multi-cloud + Edge et Souverain
**Icônes :** Nuage pour chaque modèle

## Slide 07 : Tendances architecturales 2025-2026
**Visuel :** Graphique radar avec : Cloud-Native, Serverless, Platform Engineering, FinOps+SecOps, AI-Native

## Slide 08 : Discussion avec la classe
```
💬 DISCUSSION

"Dans vos organisations respectives :
• Quel modèle de Cloud utilisez-vous ?
• Quels défis sécuritaires rencontrez-vous ?
• Qui est responsable de la sécurité Cloud ?"

⏱ 5 minutes
```
**Design :** Fond différent (bleu plus clair), grande police

## Slide 09-11 : Responsabilité partagée
**Slide 09 :** Citation + principe
**Slide 10 :** Matrice de responsabilité (tableau coloré)
**Slide 11 :** Les zones grises dangereuses (5 cas avec icônes d'alerte)

## Slide 12 : Responsabilité par provider
**Visuel :** 3 colonnes AWS/Azure/GCP avec leur approche

## Slide 13 : OWASP Cloud-Native Top 10
**Visuel :** Liste numérotée avec icônes de sévérité (rouge/orange)

## Slide 14 : CSA Top Threats
**Visuel :** Graphique en barres ou liste avec icônes

## Slide 15 : MITRE ATT&CK Cloud
**Visuel :** Reproduction simplifiée de la matrice ATT&CK Cloud (tactiques en colonnes)

## Slide 16-17 : Techniques spécifiques au Cloud
**Slide 16 :** Initial Access, Persistence, Privilege Escalation (avec exemples)
**Slide 17 :** Defense Evasion, Exfiltration (avec exemples)

## Slide 18 : Incidents majeurs — Tableau
**Visuel :** Tableau avec colonnes : Incident, Année, Cause, Impact
**Design :** Alternance de couleurs pour les lignes

## Slide 19 : Focus Capital One (2019)
**Visuel :** Diagramme d'attaque : SSRF → IMDS → IAM Role → S3 Data

## Slide 20 : Vecteurs émergents 2025-2026
**Visuel :** Icônes + descriptions courtes pour chaque vecteur

## Slide 21 : Vue d'ensemble des cadres
**Visuel :** Pyramide à 3 niveaux (Stratégique, Cloud, Réglementaire)

## Slide 22 : ISO 27017
**Contenu :** 7 contrôles supplémentaires (liste courte)

## Slide 23 : ISO 27018
**Contenu :** Obligations PII dans le Cloud

## Slide 24 : CSA CCM
**Visuel :** Roue avec les 17 domaines

## Slide 25 : NIST SP 800-144 + CIS Benchmarks
**Contenu :** Points clés de chaque

## Slide 26 : Atelier — Présentation du scénario
**Contenu :** "Incident CloudBreak Corp" — chronologie + consignes

## Slide 27 : Atelier — Questions par groupe
**Contenu :** 3 groupes, 3 angles d'analyse

## Slide 28 : Synthèse et devoir
```
📝 À RETENIR

1. Le modèle de responsabilité partagée est le fondement de la sécurité Cloud
2. La misconfiguration est la menace #1 — pas les zero-days
3. Les cadres de référence guident, mais c'est l'implémentation qui protège

📚 DEVOIR
• Lire le rapport CSA Top Threats 2024
• Identifier 3 risques Cloud dans votre organisation
• Préparer une question/cas pratique
```

---

# SÉANCE 2 à 7 — Structure identique

Chaque séance suit la même structure de slides :

```
Slide 01     : Page de titre (avec numéro de séance)
Slide 02     : Objectifs pédagogiques
Slide 03     : Agenda de la séance
Slides 04-09 : PARTIE 1 (théorie + discussion)
Slides 10-15 : PARTIE 2 (théorie + discussion)
Slide 16     : Pause ☕
Slides 17-22 : PARTIE 3 (théorie + discussion)
Slides 23-25 : Atelier pratique (consignes + scénario)
Slides 26-27 : Corrigé/Discussion de l'atelier
Slide 28     : Synthèse + "À retenir" (3 points max)
Slide 29     : Devoir pour la prochaine séance
Slide 30     : Questions ?
```

---

# ÉLÉMENTS VISUELS RÉCURRENTS

## Types de slides à préparer comme templates

### Template 1 : "Concept clé"
```
┌──────────────────────────────────────────┐
│ [TITRE DU CONCEPT]                        │
│                                           │
│ ┌─────────────────────────────────────┐  │
│ │                                      │  │
│ │     [Diagramme / Schéma central]    │  │
│ │                                      │  │
│ └─────────────────────────────────────┘  │
│                                           │
│ • Point clé 1                             │
│ • Point clé 2                             │
│ • Point clé 3                             │
│                                           │
│ 💡 "Citation ou insight clé en italique"  │
└──────────────────────────────────────────┘
```

### Template 2 : "Comparaison"
```
┌──────────────────────────────────────────┐
│ [TITRE DE LA COMPARAISON]                 │
│                                           │
│ ┌────────────┐    ┌────────────┐         │
│ │  AVANT ❌   │ vs │  APRÈS ✅   │         │
│ │             │    │             │         │
│ │ • Point 1   │    │ • Point 1   │         │
│ │ • Point 2   │    │ • Point 2   │         │
│ │ • Point 3   │    │ • Point 3   │         │
│ └────────────┘    └────────────┘         │
│                                           │
│ 🔑 Takeaway principal                     │
└──────────────────────────────────────────┘
```

### Template 3 : "Code / Configuration"
```
┌──────────────────────────────────────────┐
│ [TITRE — ex: "IAM Policy sécurisée"]      │
│                                           │
│ ┌─────────────────────────────────────┐  │
│ │ {                                    │  │
│ │   "Effect": "Allow",                │  │
│ │   "Action": ["s3:GetObject"],       │  │
│ │   "Resource": "arn:aws:s3:::...",   │  │
│ │   "Condition": { ... }              │  │
│ │ }                                    │  │
│ └─────────────────────────────────────┘  │
│                                           │
│ ✅ Ce qui est bien    ❌ Ce qu'il faut     │
│    dans cet exemple      éviter            │
└──────────────────────────────────────────┘
```

### Template 4 : "Discussion / Question"
```
┌──────────────────────────────────────────┐
│                                           │
│           💬 DISCUSSION                   │
│                                           │
│  "Question ouverte pour la classe"        │
│                                           │
│  Points de réflexion :                    │
│  1. ...                                   │
│  2. ...                                   │
│  3. ...                                   │
│                                           │
│           ⏱ X minutes                     │
│                                           │
└──────────────────────────────────────────┘
Fond : couleur différente (bleu clair ou vert pâle)
```

### Template 5 : "Atelier pratique"
```
┌──────────────────────────────────────────┐
│ 🔧 ATELIER PRATIQUE                      │
│                                           │
│ Scénario : [description courte]           │
│                                           │
│ Groupes :                                 │
│ • Groupe 1 → [angle d'analyse]            │
│ • Groupe 2 → [angle d'analyse]            │
│ • Groupe 3 → [angle d'analyse]            │
│                                           │
│ Livrables attendus :                      │
│ □ ...                                     │
│ □ ...                                     │
│                                           │
│ ⏱ 15 min travail + 15 min restitution    │
└──────────────────────────────────────────┘
Fond : couleur accent (orange pâle)
```

### Template 6 : "Alerte sécurité / Point critique"
```
┌──────────────────────────────────────────┐
│ ⚠️  POINT CRITIQUE                        │
│                                           │
│ [Message d'alerte en gros]                │
│                                           │
│ Pourquoi c'est important :                │
│ ____________________________________________│
│                                           │
│ Ce que vous devez faire :                 │
│ ____________________________________________│
│                                           │
└──────────────────────────────────────────┘
Fond : rouge pâle, bordure rouge
```

---

# ANIMATIONS RECOMMANDÉES

| Élément | Animation | Utilisation |
|---------|-----------|-------------|
| Bullet points | Apparition un par un | Présentation de concepts |
| Diagrammes | Build progressif | Architectures complexes |
| Tableaux | Ligne par ligne | Comparaisons |
| Code | Highlight par bloc | Explication de code |
| Alertes | Zoom in | Points critiques |

**Principe :** Garder les animations simples et fonctionnelles. Pas d'effets fantaisistes qui détournent l'attention du contenu.

---

# NOMBRE TOTAL DE SLIDES ESTIMÉ

| Séance | Slides | Dont ateliers |
|--------|--------|---------------|
| Séance 1 | 28-30 | 3 |
| Séance 2 | 28-30 | 3 |
| Séance 3 | 25-28 | 3 |
| Séance 4 | 28-30 | 3 |
| Séance 5 | 25-28 | 3 |
| Séance 6 | 28-30 | 3 |
| Séance 7 | 20-25 | N/A (projet) |
| **TOTAL** | **~190 slides** | **~18** |

---

# TIPS POUR LA PRÉSENTATION ORALE

1. **Commencer chaque séance par un rappel de 5 min** de la séance précédente — demander aux étudiants de résumer
2. **Alterner théorie/discussion toutes les 15-20 min** — le public professionnel a beaucoup à partager
3. **Utiliser des anecdotes de terrain** — les incidents réels marquent plus que les concepts abstraits
4. **Poser des questions ouvertes** — "Comment feriez-vous dans votre organisation ?"
5. **Terminer chaque partie par un "À retenir en 1 phrase"**
6. **Les pauses sont sacrées** — 15 min à mi-parcours, pas négociable
7. **Le dernier slide n'est pas "Questions ?" mais "Ce que vous devez retenir"** — les questions viennent naturellement
