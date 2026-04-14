# FICHE ÉTUDIANT — SÉANCE 2
## Gestion des Identités, des Accès et Zero Trust

**Nom :** _______________________ **Date :** _______________

---

### 1. AUTHENTIFICATION vs AUTORISATION

| Concept | Définition | Exemple Cloud |
|---------|-----------|---------------|
| Authentification | | |
| Autorisation | | |
| Non-répudiation | | |

---

### 2. AUDIT DE POLITIQUES IAM

**Politique A — "DeveloperPolicy"** :
```json
{ "Effect": "Allow", "Action": "*", "Resource": "*" }
```

| Question | Réponse |
|----------|---------|
| Problème principal | |
| Principe violé | |
| Risque concret | |
| Correction proposée | |

**Politique B — "CI-CD-Pipeline"** (peut créer des utilisateurs IAM + AssumeRole sur *) :

| Question | Réponse |
|----------|---------|
| Pourquoi c'est dangereux | |
| Scénario d'exploitation | |
| Correction proposée | |

**Politique C — Trust Policy** avec `"Principal": {"AWS": "*"}` :

| Question | Réponse |
|----------|---------|
| Ce que ça signifie | |
| Risque | |
| Correction | |

---

### 3. ZERO TRUST — 7 principes NIST SP 800-207

Citez 4 des 7 principes :
1. ________________________________________________________________
2. ________________________________________________________________
3. ________________________________________________________________
4. ________________________________________________________________

**Les 4 phases d'implémentation :**
| Phase | Durée | Objectif principal |
|-------|-------|-------------------|
| 1 | 3-6 mois | |
| 2 | 6-12 mois | |
| 3 | 12-18 mois | |
| 4 | 18-24 mois | |

---

### 4. EXERCICE : DESIGN ZERO TRUST POUR VOTRE ORGANISATION

**Situation actuelle de votre organisation :**

| Élément | État actuel | Score (1-5) |
|---------|------------|:-----------:|
| SSO (Single Sign-On) | | |
| MFA (Multi-Factor Auth) | | |
| Gestion des accès privilégiés (PAM) | | |
| MDM (Mobile Device Management) | | |
| Micro-segmentation réseau | | |
| Monitoring des accès | | |

**3 quick wins Zero Trust applicables dès lundi :**
1. ________________________________________________________________
2. ________________________________________________________________
3. ________________________________________________________________

---

### 5. CE QUE JE RETIENS

________________________________________________________________
________________________________________________________________
________________________________________________________________
