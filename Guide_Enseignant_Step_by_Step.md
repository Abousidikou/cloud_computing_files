# GUIDE ENSEIGNANT — STEP BY STEP
## Sécurité des SI et Cloud Computing — Master 1 MASSI (2025-2026)
### Par Ing. Abousidikou ODJO

> Ce guide te dit **exactement** quoi ouvrir, quoi distribuer, quoi dire et quoi faire, minute par minute, pour chacune des 7 séances de 3h.

---

## TABLE DES MATIÈRES

1. [Vue d'ensemble des fichiers](#vue-densemble-des-fichiers)
2. [Préparation avant le premier cours](#préparation-avant-le-premier-cours)
3. [Séance 1 — Fondamentaux et Paysage Actuel](#séance-1--fondamentaux-et-paysage-actuel-3h)
4. [Séance 2 — IAM et Zero Trust](#séance-2--iam-et-zero-trust-3h)
5. [Séance 3 — Infrastructure et Cryptographie](#séance-3--infrastructure-et-cryptographie-3h)
6. [Séance 4 — DevSecOps et CI/CD](#séance-4--devsecops-et-cicd-3h)
7. [Séance 5 — Données et Conformité](#séance-5--données-et-conformité-3h)
8. [Séance 6 — Détection, Réponse aux Incidents et IA](#séance-6--détection-réponse-aux-incidents-et-ia-3h)
9. [Séance 7 — Tendances et Projet Final](#séance-7--tendances-et-projet-final-3h)
10. [Évaluation finale](#évaluation-finale)

---

## VUE D'ENSEMBLE DES FICHIERS

Voici **tous les fichiers** dont tu disposes, classés par usage :

### Tes notes de préparation (à lire AVANT le cours, pas à distribuer)

| Séance | Fichier | Contenu |
|--------|---------|---------|
| 1 | `Seance_1_Fondamentaux_Paysage_Securite_Cloud.md` | Notes détaillées sur la donnée, CIA, responsabilité partagée, menaces |
| 2 | `Seance_2_IAM_Zero_Trust.md` | Notes sur IAM, types d'identités, Zero Trust NIST SP 800-207 |
| 3 | `Seance_3_Securite_Infra_Reseaux_Cloud.md` | Notes sur VPC, Security Groups, NACLs, cryptographie, KMS |
| 4 | `Seance_4_DevSecOps_CICD.md` | Notes sur SAST/DAST/SCA, conteneurs, IaC, supply chain |
| 5 | `Seance_5_Donnees_Conformite.md` | Notes sur gouvernance, RGPD, NIS2, DORA, SecNumCloud |
| 6 | `Seance_6_Detection_Reponse_IA.md` | Notes sur SIEM/CNAPP, incident response, OSINT, IA |
| 7 | `Seance_7_Tendances_Projet_Final.md` | Notes sur tendances 2026+, certifications, projet final |

### Présentations (à projeter en classe)

| Séance | Fichier |
|--------|---------|
| 1 | `Presentations/Seance_1_Fondamentaux_Securite_Cloud.pptx` |
| 2 | `Presentations/Seance_2_IAM_Zero_Trust.pptx` |
| 3 | `Presentations/Seance_3_Infrastructure_Crypto.pptx` |
| 4 | `Presentations/Seance_4_DevSecOps_CICD.pptx` |
| 5 | `Presentations/Seance_5_Donnees_Conformite.pptx` |
| 6 | `Presentations/Seance_6_Detection_IR_IA_OSINT.pptx` |
| 7 | `Presentations/Seance_7_Tendances_Projet_Final.pptx` |

### Fiches étudiants (à imprimer et distribuer)

| Séance | Fichier |
|--------|---------|
| 1 | `github_repo/fiches/Fiche_Seance_1_Fondamentaux.md` |
| 2 | `github_repo/fiches/Fiche_Seance_2_IAM_ZeroTrust.md` |
| 3 | `github_repo/fiches/Fiche_Seance_3_Infra_Crypto.md` |
| 4 | `github_repo/fiches/Fiche_Seance_4_DevSecOps.md` |
| 5 | `github_repo/fiches/Fiche_Seance_5_Conformite.md` |
| 6 | `github_repo/fiches/Fiche_Seance_6_IR_OSINT.md` |
| 7 | `github_repo/fiches/Fiche_Seance_7_Projet_Final.md` |

### Labs pratiques (les étudiants travaillent dessus en classe)

| Séance | Dossier | Fichiers inclus |
|--------|---------|-----------------|
| 1 | `github_repo/lab-01-osint/` | `README.md`, `donnees_simulees.json`, `fiche_reponse.md` |
| 2 | `github_repo/lab-02-iam/` | `README.md`, `policies.json` |
| 3 | `github_repo/lab-03-prowler/` | `README.md` |
| 4 | `github_repo/lab-04-devsecops/` | `README.md`, `docker/Dockerfile.vulnerable`, `docker/Dockerfile.secure`, `docker/app.py`, `terraform/main.tf`, `pipeline/workflow-vulnerable.yml` |
| 5 | `github_repo/lab-05-conformite/` | `README.md`, `dossier_healthtrack.json`, `fiche_reponse.md` |
| 6 | `github_repo/lab-06-incident/` | `README.md`, `cloudtrail_logs.json`, `fiche_reponse.md` |
| 7 | `github_repo/lab-07-veille/` | `README.md`, `fiche_analyse_cve.md`, `grille_evaluation_pairs.md` |

### QCM et évaluations (à distribuer en fin de séance ou en examen)

| Fichier | Couvre |
|---------|--------|
| `Supports_Complementaires/QCM_Evaluation_Seance_1.md` | Séance 1 — 20 questions |
| `Supports_Complementaires/QCM_Evaluation_Seance_2.md` | Séance 2 — 20 questions |
| `Supports_Complementaires/QCM_Evaluation_Seances_3_a_7.md` | Séances 3 à 7 — 40 questions |
| `Supports_Complementaires/Examen_Final_Sujet_Type.md` | Examen final — 2h, 100 points |

### Ressources complémentaires

| Fichier | Usage |
|---------|-------|
| `Supports_Complementaires/Etudes_de_Cas_Detaillees.md` | Cas réels (Capital One, Equifax...) si tu as du temps en plus |
| `Supports_Complementaires/Labs_Pratiques_Detailles.md` | Instructions détaillées pour les labs avec prérequis techniques |
| `Supports_Complementaires/Bibliographie_Complete.md` | Liste de lectures pour les étudiants motivés |
| `Supports_Complementaires/Guide_Slides_PowerPoint.md` | Charte graphique des présentations |
| `github_repo/.devcontainer/devcontainer.json` | Config GitHub Codespaces (installe tous les outils automatiquement) |
| `Labs/Seance_4_commandes_lab.sh` | Commandes prêtes à copier-coller pour le lab 4 |

---

## PRÉPARATION AVANT LE PREMIER COURS

### Ce que tu fais une seule fois (avant la séance 1)

1. **Lis** `Seance_1_Fondamentaux_Paysage_Securite_Cloud.md` en entier pour maîtriser le contenu.
2. **Ouvre** `Presentations/Seance_1_Fondamentaux_Securite_Cloud.pptx` et parcours tous les slides pour t'assurer que tout s'affiche bien.
3. **Imprime** (ou convertis en PDF) la fiche `github_repo/fiches/Fiche_Seance_1_Fondamentaux.md` — un exemplaire par étudiant.
4. **Imprime** le QCM `Supports_Complementaires/QCM_Evaluation_Seance_1.md` — un exemplaire par étudiant.
5. **Prépare l'environnement technique** : si tes étudiants vont faire les labs sur machine, pousse le dossier `github_repo/` sur un repo GitHub pour qu'ils puissent ouvrir un Codespace (le `.devcontainer` installera automatiquement Trivy, Checkov, Hadolint, Prowler, etc.). Sinon, prévois de faire les labs en mode démo.
6. **Vérifie** que tu as un vidéoprojecteur et un accès internet.

### Avant chaque séance (routine)

1. Lis les notes markdown de la séance (`Seance_X_*.md`).
2. Parcours le PowerPoint correspondant.
3. Imprime la fiche étudiant + le QCM.
4. Vérifie que le lab fonctionne (ouvre le README, teste les fichiers JSON/Dockerfile/Terraform si applicable).

---

## SÉANCE 1 — Fondamentaux et Paysage Actuel (3h)

### BLOC 1 : Accueil et introduction (10 min)
**Durée :** 09h00 - 09h10

**Ce que tu fais :**
- Ouvre `Presentations/Seance_1_Fondamentaux_Securite_Cloud.pptx` et projette-le.
- **Slide 1** : Présente-toi, présente le cours (7 séances), le mode d'évaluation.
- **Slide 2** : Lis les 5 objectifs pédagogiques avec les étudiants.
- **Slide 3** : Montre l'agenda de la séance pour qu'ils sachent à quoi s'attendre.
- **Distribue** la fiche imprimée `github_repo/fiches/Fiche_Seance_1_Fondamentaux.md` à chaque étudiant. Dis-leur : *"Gardez cette fiche devant vous, on la remplira ensemble au fur et à mesure."*

---

### BLOC 2 : Théorie — La Donnée (30 min)
**Durée :** 09h10 - 09h40

**Ce que tu fais :**
- **Slide 4** (section divider) : Annonce *"On commence par le plus important : ce qu'on protège. La donnée."*
- **Slide 5** (citation) : Lis la citation à voix haute. Insiste : *"Tout ce qu'on va voir pendant 7 séances — chiffrement, IAM, monitoring — existe pour protéger LA DONNÉE."*
- **Slide 6** : Explique la définition d'une donnée et les 6 types (personnelles, sensibles, financières, d'entreprise, opérationnelles, métadonnées). Pour chaque type, demande un exemple concret aux étudiants.
- **Slide 7** : Présente le cycle de vie en 6 phases (Création → Stockage → Utilisation → Partage → Archivage → Destruction). Pour chaque phase, explique l'action de sécurité associée.
- **Slide 8** : Pose les 5 questions clés (Où ? Qui ? Comment ? Pourquoi ? Combien de temps ?). Lance un rapide tour de table : *"Dans vos organisations, qui peut répondre à ces 5 questions ?"*
- **Slide 9** : Présente les 4 statistiques chiffrées (120 ZB, 60%, $4.88M, 277 jours). Laisse le temps aux étudiants de réagir.
- **Slide 10** : Présente les 4 statistiques complémentaires (82% facteur humain, $170B marché, 95% erreurs de config, 3x attaques API).
- **Slide 11** (discussion) : Pose la question *"Dans vos organisations, savez-vous exactement où sont vos données les plus sensibles ?"* Laisse 3-4 étudiants répondre.

**Transition :** *"Maintenant qu'on sait CE qu'on protège, voyons les PRINCIPES pour le protéger."*

---

### BLOC 3 : Théorie — Triade CIA et vocabulaire (20 min)
**Durée :** 09h40 - 10h00

**Ce que tu fais :**
- **Slide 12** : Présente les 3 piliers (Confidentialité, Intégrité, Disponibilité) avec les implémentations Cloud pour chacun. Demande aux étudiants de commencer à remplir le **tableau CIA de la section 2 de leur fiche**.
- **Slide 13** : Montre les menaces concrètes sur chaque pilier. Pour chaque menace, demande *"Quel pilier est attaqué ici ?"*
- **Slide 14** : Vocabulaire essentiel (Menace, Vulnérabilité, Risque, Authentification, Autorisation, Non-répudiation). Insiste sur la différence entre menace et vulnérabilité.

**Action étudiants (5 min) :**
> Demande-leur de remplir **l'exercice CIA de la section 2** de la fiche (5 incidents → quel pilier CIA ?). Corrige à l'oral rapidement :
> - Bucket S3 public → **Confidentialité**
> - Ransomware → **Disponibilité** (et Intégrité)
> - DDoS → **Disponibilité**
> - Modification BDD → **Intégrité**
> - Phishing credentials → **Confidentialité**

---

### BLOC 4 : Théorie — Cloud et responsabilité partagée (35 min)
**Durée :** 10h00 - 10h35

**Ce que tu fais :**
- **Slide 15** (section divider) : *"Passons au Cloud. On va voir qui est responsable de quoi."*
- **Slide 16** : Chronologie du Cloud Computing (2006-2026). Parcours rapidement les grandes dates.
- **Slide 17** : Les 5 modèles de service (IaaS, PaaS, SaaS, FaaS, XaaS). Pour chacun, donne un exemple concret (AWS EC2, Heroku, Google Workspace, AWS Lambda...).
- **Slide 18** (citation) : *"La sécurité DU Cloud = provider. La sécurité DANS le Cloud = client."* Écris-le au tableau si possible, c'est LA phrase clé du cours.
- **Slide 19** : Matrice de responsabilité partagée. Explique couche par couche.

**Action étudiants (5 min) :**
> Demande-leur de remplir le **tableau de la section 3** de la fiche (CLIENT ou PROVIDER pour chaque couche en IaaS/PaaS/SaaS). Corrige :
> - Données → toujours **CLIENT**
> - Applications → CLIENT en IaaS et PaaS, **PROVIDER** en SaaS
> - OS → CLIENT en IaaS, **PROVIDER** en PaaS et SaaS
> - Infra physique → toujours **PROVIDER**

- **Slide 20** : Les zones grises dangereuses (S3 buckets publics, patching conteneurs, chiffrement par défaut...). Mentionne les incidents réels (Snowflake 2024, Qilin ransomware). C'est ici que tu fais peur aux étudiants avec des cas réels.

---

### BLOC 5 : Pause café (15 min)
**Durée :** 10h35 - 10h50

---

### BLOC 6 : Théorie — Panorama des menaces (30 min)
**Durée :** 10h50 - 11h20

**Ce que tu fais :**
- **Slide 21** (section divider) : *"Maintenant on entre dans le vif du sujet : qui nous attaque et comment."*
- **Slide 22** : Le SI et ce qui est menacé (perturbation, coûts, confiance, propriété intellectuelle).
- **Slide 23** : Incidents majeurs — études de cas. Parcours les cas rapidement.
- **Slide 24** : Cas détaillé MGM Resorts (2023) — attaque en 5 étapes, >$100M de pertes. Raconte l'histoire comme un récit : *"Un attaquant appelle le helpdesk, se fait passer pour un employé..."*
- **Slide 25** : OWASP Cloud-Native Top 10. Lis les 10 points, insiste sur les 3 premiers (Misconfiguration, IAM, APIs non sécurisées).
- **Slide 26** : MITRE ATT&CK matrice Cloud. Explique les 5 phases (Initial Access → Exfiltration) et les vecteurs émergents 2025-2026.

---

### BLOC 7 : Théorie — Cadres de référence (20 min)
**Durée :** 11h20 - 11h40

**Ce que tu fais :**
- **Slide 27** (section divider) : *"Comment se protéger ? Il existe des cadres de référence."*
- **Slide 28** : La pyramide des cadres (Stratégiques → Spécifiques Cloud → Réglementaires → Opérationnels). Explique chaque niveau.
- **Slide 29** : Focus sur CSA CCM (197 contrôles, 17 domaines) et CIS Benchmarks (2 niveaux, automatisables).

---

### BLOC 8 : Exercice de classification des données (5 min)
**Durée :** 11h40 - 11h45

**Ce que tu fais :**
- Demande aux étudiants de remplir **l'exercice de la section 1** de la fiche (classer 6 données en C1-C4).
- Corrige rapidement à l'oral :
  - Adresse email client → **C3 (Confidentiel)** — donnée personnelle RGPD
  - Clé de chiffrement maître KMS → **C4 (Très Secret)** — compromission = tout est perdu
  - Documentation technique publique → **C1 (Public)**
  - Numéro de carte bancaire → **C4 (Très Secret)** — PCI-DSS
  - Email interne d'équipe → **C2 (Interne)**
  - Dossier médical → **C4 (Très Secret)** — donnée de santé RGPD

---

### BLOC 9 : Atelier en groupe — Incident CloudBreak Corp (30 min)
**Durée :** 11h45 - 12h15

**Ce que tu fais :**

1. **Divise la classe en 3 groupes** :
   - **G1 — Analyse** : reconstituer la timeline de l'attaque
   - **G2 — Réponse** : proposer les actions de containment
   - **G3 — Prévention** : proposer les contrôles préventifs

2. **Lis le scénario à voix haute** (section 4 de la fiche) :
   > *"09h00 — Un développeur de CloudBreak Corp pousse accidentellement des clés AWS sur un repo GitHub public. En 25 minutes, un attaquant a compromis tout le compte AWS."*

3. **Les étudiants travaillent en groupe (15 min)** sur la section 4 de leur fiche :
   - G1 remplit la timeline (09:00 push de clés → 09:15 scan automatisé → 09:16 connexion API → 09:20 escalade de privilèges → 09:25 exfiltration → 11:00 crypto-mining)
   - G2 écrit 3 actions de containment (révoquer les clés, isoler les instances, activer les logs)
   - G3 écrit 3 contrôles préventifs (pre-commit hooks, rotation automatique, least privilege)

4. **Restitution (10 min)** : chaque groupe présente ses résultats. Tu complètes et corriges avec le **slide 31** (corrigé des contrôles préventifs).

5. **Slide 32** : Résumé "À retenir" + devoirs.

---

### BLOC 10 : Lab OSINT — Reconnaissance passive (20 min, optionnel si le temps le permet)
**Durée :** 12h15 - 12h35

**Ce que tu fais :**
- Dis aux étudiants d'ouvrir `github_repo/lab-01-osint/README.md`.
- Distribue (ou projette) le fichier `github_repo/lab-01-osint/donnees_simulees.json`. Ce fichier contient des données simulées de la société fictive MediCloud Corp : enregistrements DNS, certificats SSL, buckets S3 exposés, repos GitHub, patterns d'emails.
- Les étudiants analysent ces données et remplissent `github_repo/lab-01-osint/fiche_reponse.md` : ils doivent cartographier toute la surface d'exposition Cloud de MediCloud.
- Correction rapide : *"Qu'avez-vous trouvé ? Quels sont les risques ?"*

> **Si tu manques de temps** : donne ce lab en devoir maison.

---

### BLOC 11 : QCM d'évaluation (15 min)
**Durée :** 12h35 - 12h50

**Ce que tu fais :**
- Distribue `Supports_Complementaires/QCM_Evaluation_Seance_1.md` (20 questions).
- Si tu manques de temps, sélectionne 10 questions sur les 20.
- Ramasse les copies ou corrige collectivement.

---

### BLOC 12 : Clôture (10 min)
**Durée :** 12h50 - 13h00

- Les étudiants remplissent la **section 5** de leur fiche ("Ce que je retiens" — 3 points + 1 question à approfondir).
- Annonce les devoirs (mentionnés sur le dernier slide).
- Annonce le sujet de la séance 2 : *"La prochaine fois, on parle IAM et Zero Trust — qui a accès à quoi et comment on vérifie."*

---
---

## SÉANCE 2 — IAM et Zero Trust (3h)

### BLOC 1 : Rappel et introduction (10 min)
**Durée :** 09h00 - 09h10

**Ce que tu fais :**
- Ouvre `Presentations/Seance_2_IAM_Zero_Trust.pptx`.
- Rappel rapide de la séance 1 : *"La donnée c'est ce qu'on protège. La triade CIA c'est comment. Aujourd'hui on voit QUI a accès."*
- **Distribue** la fiche `github_repo/fiches/Fiche_Seance_2_IAM_ZeroTrust.md`.

---

### BLOC 2 : Théorie — Authentification et Autorisation (25 min)
**Durée :** 09h10 - 09h35

**Ce que tu fais :**
- Présente la différence fondamentale : Authentification (qui es-tu ?) vs Autorisation (qu'as-tu le droit de faire ?).
- Types d'identités Cloud : humaines, workloads, services.
- Mécanismes modernes : MFA, Passkeys, FIDO2, tokens JWT/SAML.
- Fédération d'identités : SSO, SAML, OIDC.

**Action étudiants (5 min) :**
> Demande-leur de remplir le **tableau de la section 1** de la fiche (définitions + exemples Cloud pour Authentification, Autorisation, Non-répudiation).

> **Ton support de préparation :** `Seance_2_IAM_Zero_Trust.md`

---

### BLOC 3 : Théorie — Politiques IAM AWS (30 min)
**Durée :** 09h35 - 10h05

**Ce que tu fais :**
- Explique la structure d'une politique IAM : Effect / Action / Resource / Condition.
- La règle d'or : **Deny l'emporte toujours** (explicit deny > explicit allow > implicit deny).
- Principe du moindre privilège (Least Privilege).
- Permission Boundaries et Service Control Policies (SCP).
- Cas concrets d'escalade de privilèges :
  - Un développeur avec `iam:CreateUser` peut se créer un admin
  - Un pipeline CI/CD avec `iam:AttachRolePolicy` peut s'auto-promouvoir

---

### BLOC 4 : Théorie — Zero Trust (20 min)
**Durée :** 10h05 - 10h25

**Ce que tu fais :**
- Explique le concept : *"Ne jamais faire confiance, toujours vérifier."*
- Les 7 principes NIST SP 800-207.
- Les 4 phases d'implémentation (3-6 mois → 6-12 mois → 12-18 mois → 18-24 mois).
- Cas concret : comment Google a implémenté BeyondCorp après une attaque.

---

### BLOC 5 : Pause café (15 min)
**Durée :** 10h25 - 10h40

---

### BLOC 6 : Pratique — Audit de politiques IAM (30 min)
**Durée :** 10h40 - 11h10

**Ce que tu fais :**
- Demande aux étudiants d'ouvrir la **section 2** de leur fiche.
- Projette chaque politique une par une et laisse-les analyser :

**Politique A — "DeveloperPolicy" (10 min) :**
```json
{ "Effect": "Allow", "Action": "*", "Resource": "*" }
```
- *"Qu'est-ce qui ne va pas ?"* → Accès total à tout AWS
- *"Quel principe est violé ?"* → Least Privilege
- *"Risque concret ?"* → Le dev peut supprimer des bases de prod, créer des admins, exfiltrer des données
- *"Comment corriger ?"* → Limiter aux actions et ressources spécifiques du poste

**Politique B — "CI-CD-Pipeline" (10 min) :**
- Peut créer des utilisateurs IAM + AssumeRole sur *
- *"Pourquoi c'est dangereux ?"* → Le pipeline peut se créer un compte admin
- *"Scénario d'exploitation ?"* → Un attaquant compromet le pipeline → crée un user admin → accès permanent
- *"Correction ?"* → Limiter aux rôles spécifiques, interdire iam:CreateUser

**Politique C — Trust Policy avec `"Principal": {"AWS": "*"}` (10 min) :**
- *"Que signifie le * dans Principal ?"* → N'importe quel compte AWS au monde peut assumer ce rôle
- *"Risque ?"* → Un attaquant avec n'importe quel compte AWS peut entrer dans votre infrastructure
- *"Correction ?"* → Spécifier l'ARN exact du compte autorisé + ajouter une condition ExternalId

---

### BLOC 7 : Pratique — Zero Trust (10 min)
**Durée :** 11h10 - 11h20

**Ce que tu fais :**
- Les étudiants remplissent la **section 3** de la fiche : citer 4 principes Zero Trust et compléter les 4 phases.
- Correction rapide à l'oral.

---

### BLOC 8 : Pratique — Design Zero Trust pour votre organisation (10 min)
**Durée :** 11h20 - 11h30

**Ce que tu fais :**
- Les étudiants remplissent la **section 4** de la fiche :
  - Évaluer leur organisation sur 6 critères (SSO, MFA, PAM, MDM, micro-segmentation, monitoring) avec un score de 1 à 5.
  - Proposer 3 quick wins applicables dès lundi.
- Demande à 2-3 étudiants de partager leurs quick wins.

---

### BLOC 9 : Lab IAM — Analyse de politiques vulnérables (30 min)
**Durée :** 11h30 - 12h00

**Ce que tu fais :**
- Dis aux étudiants d'ouvrir `github_repo/lab-02-iam/README.md`.
- Distribue (ou projette) `github_repo/lab-02-iam/policies.json` — 4 politiques AWS volontairement vulnérables (plus détaillées que celles de la fiche).
- Pour chaque politique, les étudiants doivent :
  1. Identifier la faille précise
  2. Décrire un scénario d'exploitation réaliste
  3. Écrire la politique corrigée en JSON
- Correction en groupe : chaque groupe présente une politique.

---

### BLOC 10 : QCM d'évaluation (15 min)
**Durée :** 12h00 - 12h15

- Distribue `Supports_Complementaires/QCM_Evaluation_Seance_2.md` (20 questions sur IAM et Zero Trust).

---

### BLOC 11 : Clôture (10 min)
**Durée :** 12h15 - 12h25

- Section 5 de la fiche : "Ce que je retiens".
- Annonce la séance 3 : *"La prochaine fois on descend dans les couches réseau et cryptographie."*

---
---

## SÉANCE 3 — Infrastructure et Cryptographie (3h)

### BLOC 1 : Rappel et introduction (10 min)
**Durée :** 09h00 - 09h10

- Ouvre `Presentations/Seance_3_Infrastructure_Crypto.pptx`.
- Rappel : *"Séance 1 = la donnée. Séance 2 = qui y accède. Aujourd'hui = comment on protège le réseau et on chiffre."*
- **Distribue** la fiche `github_repo/fiches/Fiche_Seance_3_Infra_Crypto.md`.

> **Ton support :** `Seance_3_Securite_Infra_Reseaux_Cloud.md`

---

### BLOC 2 : Théorie — Architecture réseau Cloud (35 min)
**Durée :** 09h10 - 09h45

**Ce que tu fais :**
- VPC (Virtual Private Cloud) : concept, sous-réseaux publics/privés.
- Security Groups vs NACLs :
  - SG = stateful, au niveau instance, allow-only
  - NACL = stateless, au niveau sous-réseau, allow + deny
- Topologies réseau : hub-and-spoke, transit gateway.
- Protection DDoS (AWS Shield) et WAF (Web Application Firewall).
- Dessine un schéma au tableau si possible : Internet → WAF → ALB → SG → Instance → NACL → Sous-réseau.

---

### BLOC 3 : Théorie — Cryptographie Cloud (30 min)
**Durée :** 09h45 - 10h15

**Ce que tu fais :**
- Chiffrement at-rest vs in-transit.
- KMS (Key Management Service) : CMK, DEK, envelope encryption.
- Explique l'envelope encryption avec un schéma :
  - Donnée → chiffrée avec DEK → DEK chiffrée avec CMK → CMK protégée dans KMS
- TLS/mTLS pour le transit.
- Cas pratique : chiffrement S3 (SSE-S3, SSE-KMS, SSE-C) — quand utiliser lequel ?

---

### BLOC 4 : Pause café (15 min)
**Durée :** 10h15 - 10h30

---

### BLOC 5 : Pratique avec la fiche (30 min)
**Durée :** 10h30 - 11h00

**Ce que tu fais :**
- Les étudiants remplissent la fiche `Fiche_Seance_3_Infra_Crypto.md` :
  1. Compléter les couches de défense réseau (de l'extérieur vers l'intérieur).
  2. Tableau comparatif Security Group vs NACL (stateful/stateless, niveau, règles...).
  3. Scénarios de chiffrement : pour chaque situation, quel type de chiffrement utiliser ?
- Correction collective pour chaque exercice.

---

### BLOC 6 : Lab Prowler — Scan de configuration (45 min)
**Durée :** 11h00 - 11h45

**Ce que tu fais :**
- Dis aux étudiants d'ouvrir `github_repo/lab-03-prowler/README.md`.

**Option A — Avec GitHub Codespaces (idéale) :**
1. Les étudiants ouvrent un Codespace depuis le repo GitHub (le `.devcontainer` installe Prowler automatiquement).
2. Ils configurent les credentials AWS (Free Tier).
3. Ils lancent Prowler : `prowler aws --severity critical high`.
4. Ils analysent les résultats : prioriser les 5+ findings critiques.
5. Pour chaque finding, ils documentent : risque, remédiation, commande CLI.

**Option B — En mode démo (si pas d'accès AWS) :**
1. Tu fais la démo Prowler toi-même sur ton écran.
2. Tu projettes les résultats.
3. Les étudiants analysent les findings que tu projettes et proposent des remédiations.

> **Ressource complémentaire :** `Supports_Complementaires/Labs_Pratiques_Detailles.md` contient les instructions détaillées d'installation de Prowler.

---

### BLOC 7 : QCM + Clôture (15 min)
**Durée :** 11h45 - 12h00

- Distribue les questions de la séance 3 depuis `Supports_Complementaires/QCM_Evaluation_Seances_3_a_7.md` (les 8 premières questions environ).
- Section "Ce que je retiens" de la fiche.
- Annonce séance 4 : *"La prochaine fois, on sécurise le code et les pipelines CI/CD."*

---
---

## SÉANCE 4 — DevSecOps et CI/CD (3h)

### BLOC 1 : Rappel et introduction (10 min)
**Durée :** 09h00 - 09h10

- Ouvre `Presentations/Seance_4_DevSecOps_CICD.pptx`.
- *"Jusqu'ici on a protégé les données, les accès, le réseau. Maintenant on intègre la sécurité dans le processus de développement."*
- **Distribue** la fiche `github_repo/fiches/Fiche_Seance_4_DevSecOps.md`.

> **Ton support :** `Seance_4_DevSecOps_CICD.md`

---

### BLOC 2 : Théorie — DevSecOps (25 min)
**Durée :** 09h10 - 09h35

**Ce que tu fais :**
- Le shift-left : intégrer la sécurité dès le début, pas à la fin.
- "Security as guardrail" vs "Security as gate" — la sécurité ne doit pas bloquer, elle doit guider.
- Les outils du pipeline sécurisé :
  - **SAST** (Static Analysis) : analyse le code source → trouve les failles avant l'exécution
  - **DAST** (Dynamic Analysis) : teste l'application en cours d'exécution → trouve les failles runtime
  - **SCA** (Software Composition Analysis) : analyse les dépendances → trouve les CVE dans les librairies
- SBOM (Software Bill of Materials) : inventaire de toutes les dépendances.

---

### BLOC 3 : Théorie — Conteneurs et IaC (25 min)
**Durée :** 09h35 - 10h00

**Ce que tu fais :**
- Sécurité des conteneurs Docker :
  - Images de base minimales (Alpine, distroless)
  - Multi-stage builds
  - User non-root
  - Scan de vulnérabilités (Trivy, Snyk)
- Infrastructure as Code (Terraform, CloudFormation) :
  - Avantages : reproductibilité, auditabilité, versioning
  - Risques : misconfigurations, secrets dans le code
  - Outils de scan : Checkov, TFLint, tfsec
- Supply chain : attaques sur les dépendances (typosquatting, dependency confusion).

---

### BLOC 4 : Pause café (15 min)
**Durée :** 10h00 - 10h15

---

### BLOC 5 : Pratique avec la fiche (20 min)
**Durée :** 10h15 - 10h35

- Les étudiants remplissent la fiche `Fiche_Seance_4_DevSecOps.md` :
  1. Identifier les vulnérabilités dans un extrait de Dockerfile.
  2. Analyser les risques d'un pipeline CI/CD.
  3. Compléter une checklist sécurité IaC.
  4. Étude de cas sur la gestion des secrets.
- Correction collective.

---

### BLOC 6 : Lab DevSecOps — LE PLUS GROS LAB (1h)
**Durée :** 10h35 - 11h35

**Ce que tu fais :**
- Dis aux étudiants d'ouvrir `github_repo/lab-04-devsecops/README.md`.
- Ce lab a 3 étapes. Les fichiers sont déjà dans le dossier.

**Étape 1 — Dockerfile vulnérable (20 min) :**
1. Ouvre et projette `github_repo/lab-04-devsecops/docker/Dockerfile.vulnerable`.
2. Les étudiants doivent identifier les 7+ failles :
   - Image de base trop grosse (python:3.12 au lieu de slim)
   - User root
   - Secrets hardcodés dans le Dockerfile
   - Ports inutiles exposés
   - Pas de .dockerignore
   - Pas de health check
   - Pas de multi-stage build
3. Projette ensuite `github_repo/lab-04-devsecops/docker/Dockerfile.secure` — la version corrigée. Compare ligne par ligne.
4. **Si Codespaces :** les étudiants lancent `hadolint Dockerfile.vulnerable` puis `hadolint Dockerfile.secure` pour voir la différence.

**Étape 2 — Terraform vulnérable (20 min) :**
1. Ouvre et projette `github_repo/lab-04-devsecops/terraform/main.tf`.
2. Les étudiants identifient les failles :
   - Bucket S3 sans chiffrement
   - Security Group avec SSH ouvert au monde (0.0.0.0/0)
   - RDS public
   - Pas de backups activés
   - Pas de logging
3. **Si Codespaces :** lancer `checkov -f main.tf` et analyser les résultats.

**Étape 3 — Pipeline CI/CD vulnérable (20 min) :**
1. Ouvre et projette `github_repo/lab-04-devsecops/pipeline/workflow-vulnerable.yml`.
2. Les étudiants identifient les 7 risques :
   - `pull_request_target` au lieu de `pull_request`
   - Permissions `write-all`
   - Exécution de code non-trusté
   - Secrets dans les variables d'environnement
   - Pas de pinning des versions d'actions
   - Pas de scan de sécurité
   - Artefacts non signés

> **Aide-mémoire commandes :** `Labs/Seance_4_commandes_lab.sh` contient toutes les commandes Hadolint, Trivy, Gitleaks, Checkov prêtes à copier-coller.

---

### BLOC 7 : QCM + Clôture (15 min)
**Durée :** 11h35 - 11h50

- Questions DevSecOps depuis `Supports_Complementaires/QCM_Evaluation_Seances_3_a_7.md`.
- Annonce séance 5 : *"La prochaine fois, on parle conformité : RGPD, NIS2, DORA."*

---
---

## SÉANCE 5 — Données et Conformité (3h)

### BLOC 1 : Rappel et introduction (10 min)
**Durée :** 09h00 - 09h10

- Ouvre `Presentations/Seance_5_Donnees_Conformite.pptx`.
- *"On a sécurisé les données, les accès, le réseau, le code. Maintenant il faut prouver qu'on est conforme à la loi."*
- **Distribue** la fiche `github_repo/fiches/Fiche_Seance_5_Conformite.md`.

> **Ton support :** `Seance_5_Donnees_Conformite.md`

---

### BLOC 2 : Théorie — Gouvernance des données et techniques de protection (35 min)
**Durée :** 09h10 - 09h45

**Ce que tu fais :**
- Gouvernance des données : classification, ownership, retention.
- Les 4 techniques de protection :
  - **Chiffrement** : réversible avec clé, protège la confidentialité
  - **Tokenisation** : remplace par un jeton, pas de relation mathématique
  - **Pseudonymisation** : remplace les identifiants, réversible (toujours donnée personnelle au sens RGPD)
  - **Anonymisation** : irréversible, ce n'est plus une donnée personnelle
- Quand utiliser quoi ? Exemples concrets pour chaque technique.

---

### BLOC 3 : Théorie — Réglementations (30 min)
**Durée :** 09h45 - 10h15

**Ce que tu fais :**
- **RGPD** : les 7 principes, les rôles (Responsable de Traitement vs Sous-Traitant), les droits des personnes, les sanctions (jusqu'à 4% du CA mondial).
- **NIS2** : directive européenne sur la sécurité des réseaux, qui est concerné, obligations.
- **DORA** : règlement sur la résilience numérique du secteur financier.
- **SecNumCloud** : qualification ANSSI pour les services Cloud de confiance.
- **PSSIE Bénin** : cadre national applicable au contexte local.
- Méthodologie d'audit de conformité : comment vérifier qu'on est conforme ?

---

### BLOC 4 : Pause café (15 min)
**Durée :** 10h15 - 10h30

---

### BLOC 5 : Pratique avec la fiche (20 min)
**Durée :** 10h30 - 10h50

- Les étudiants remplissent la fiche `Fiche_Seance_5_Conformite.md` :
  1. **Tableau comparatif** : pour chaque technique (chiffrement, tokenisation, pseudonymisation, anonymisation), indiquer si c'est réversible, si ça reste une donnée personnelle RGPD, et un cas d'usage.
  2. **Exercice rôles RGPD** : pour chaque acteur d'un scénario, déterminer s'il est Responsable de Traitement ou Sous-Traitant.
  3. **Checklist de conformité** : vérifier un scénario contre les exigences RGPD.
- Correction collective.

---

### BLOC 6 : Lab Audit RGPD — HealthTrack SAS (45 min)
**Durée :** 10h50 - 11h35

**Ce que tu fais :**
- Dis aux étudiants d'ouvrir `github_repo/lab-05-conformite/README.md`.
- Distribue (ou projette) `github_repo/lab-05-conformite/dossier_healthtrack.json`.

**Le scénario :** HealthTrack SAS est une startup santé qui utilise :
- CloudFront pour le CDN
- Lambda pour le backend
- RDS pour la base de données patients
- Auth0 pour l'authentification
- Google Analytics pour le tracking

**Les étudiants doivent :**
1. Lire le dossier d'architecture complet.
2. Identifier toutes les non-conformités RGPD et ISO 27018 (ex : Google Analytics sans consentement ? RDS chiffré ? Données de santé sur quel serveur ? Transfert hors UE ?).
3. Pour chaque non-conformité : expliquer le risque et proposer la remédiation.
4. Remplir `github_repo/lab-05-conformite/fiche_reponse.md`.

**Correction (10 min) :** tour de table des findings. Les points clés à trouver :
- Google Analytics → transfert de données vers les USA → problème RGPD
- Données de santé → nécessitent un hébergement HDS en France
- Auth0 → sous-traitant, vérifier les clauses contractuelles
- Logs → durée de conservation à définir

---

### BLOC 7 : QCM + Clôture (15 min)
**Durée :** 11h35 - 11h50

- Questions conformité depuis `Supports_Complementaires/QCM_Evaluation_Seances_3_a_7.md`.
- Annonce séance 6 : *"La prochaine fois, vous devenez des incident responders."*

---
---

## SÉANCE 6 — Détection, Réponse aux Incidents et IA (3h)

### BLOC 1 : Rappel et introduction (10 min)
**Durée :** 09h00 - 09h10

- Ouvre `Presentations/Seance_6_Detection_IR_IA_OSINT.pptx`.
- *"On a tout sécurisé. Mais un jour, ça va quand même arriver. Comment on détecte et comment on répond ?"*
- **Distribue** la fiche `github_repo/fiches/Fiche_Seance_6_IR_OSINT.md`.

> **Ton support :** `Seance_6_Detection_Reponse_IA.md`

---

### BLOC 2 : Théorie — Monitoring et détection (30 min)
**Durée :** 09h10 - 09h40

**Ce que tu fais :**
- L'évolution du monitoring :
  - **SIEM** : agrège les logs, corrèle les événements
  - **CSPM** : vérifie les configurations Cloud en continu
  - **CWPP** : protège les workloads (conteneurs, VM, serverless)
  - **CNAPP** : plateforme unifiée qui combine tout
- CloudTrail, CloudWatch, GuardDuty — les outils AWS natifs.
- Les signaux d'alerte : connexions inhabituelles, escalade de privilèges, exfiltration de données.

---

### BLOC 3 : Théorie — Incident Response (25 min)
**Durée :** 09h40 - 10h05

**Ce que tu fais :**
- Classification de sévérité :
  - **P1 (Critique)** : breach active, données exfiltrées → réponse immédiate
  - **P2 (Élevé)** : compromission confirmée, pas encore d'exfiltration → réponse en 1h
  - **P3 (Moyen)** : activité suspecte, pas de compromission confirmée → réponse en 4h
  - **P4 (Bas)** : anomalie à investiguer → réponse en 24h
- Les 6 phases NIST IR : Préparation → Identification → Containment → Éradication → Récupération → Leçons apprises.
- MITRE ATT&CK Cloud : mapper chaque action de l'attaquant sur la matrice.

---

### BLOC 4 : Théorie — OSINT et IA (20 min)
**Durée :** 10h05 - 10h25

**Ce que tu fais :**
- OSINT (Open Source Intelligence) : techniques de reconnaissance passive.
- Le rôle de l'IA en cybersécurité :
  - Côté défense : détection d'anomalies, automatisation de la réponse, analyse de logs
  - Côté attaque : phishing généré par IA, deepfakes, prompt injection
- Avenir : SOC augmenté par l'IA, autonomous threat hunting.

---

### BLOC 5 : Pause café (15 min)
**Durée :** 10h25 - 10h40

---

### BLOC 6 : Pratique avec la fiche (20 min)
**Durée :** 10h40 - 11h00

- Les étudiants remplissent la fiche `Fiche_Seance_6_IR_OSINT.md` :
  1. Exercice de classification de sévérité (plusieurs scénarios → P1/P2/P3/P4).
  2. Construction d'une timeline MITRE ATT&CK à partir d'un scénario.
  3. Commandes CLI de containment (révoquer des clés, isoler des instances...).
- Correction collective.

---

### BLOC 7 : Lab Incident Response — Simulation en direct (1h)
**Durée :** 11h00 - 12h00

**C'est le lab le plus immersif du cours.** Les étudiants jouent le rôle d'une équipe IR.

**Ce que tu fais :**
- Dis aux étudiants d'ouvrir `github_repo/lab-06-incident/README.md`.
- Distribue `github_repo/lab-06-incident/cloudtrail_logs.json`.

**Le scénario :** 11 événements CloudTrail sur 25 minutes. L'attaque se déroule ainsi :
1. Login console suspect (pas de MFA, IP étrangère)
2. Énumération des ressources
3. Création d'un nouvel utilisateur IAM (persistence)
4. Escalade de privilèges (AttachAdminPolicy)
5. Lancement de plusieurs instances EC2 (crypto-mining)
6. Exfiltration de données depuis S3
7. Tentative de suppression des logs CloudTrail

**Les étudiants doivent (en groupe) :**
1. **Lire chaque événement** du JSON et reconstituer la **timeline complète** de l'attaque (qui, quoi, quand, depuis où).
2. **Mapper chaque action** sur la matrice MITRE ATT&CK (ex : login suspect = Initial Access, création user = Persistence, etc.).
3. **Classifier** la sévérité → c'est un **P1** (breach active avec exfiltration).
4. **Écrire les commandes de containment** exactes :
   - `aws iam delete-login-profile --user-name <attacker_user>`
   - `aws iam detach-user-policy --user-name <user> --policy-arn <admin_policy>`
   - `aws ec2 stop-instances --instance-ids <mining_instances>`
   - `aws iam update-access-key --access-key-id <key> --status Inactive`
5. **Identifier la root cause** : comment l'attaquant est entré ? (credentials compromises, pas de MFA).
6. Remplir `github_repo/lab-06-incident/fiche_reponse.md`.

**Restitution (15 min) :** chaque groupe présente sa timeline et ses actions de containment. Tu complètes et corriges.

> **Ambiance :** Mets un timer visible (25 min de travail). Joue le rôle du "management qui appelle toutes les 5 minutes pour savoir si c'est résolu" pour ajouter du stress réaliste.

---

### BLOC 8 : QCM + Clôture (15 min)
**Durée :** 12h00 - 12h15

- Questions IR depuis `Supports_Complementaires/QCM_Evaluation_Seances_3_a_7.md`.
- Annonce séance 7 : *"Dernière séance : on regarde vers le futur et vous présentez vos projets."*

---
---

## SÉANCE 7 — Tendances et Projet Final (3h)

### BLOC 1 : Rappel général et introduction (10 min)
**Durée :** 09h00 - 09h10

- Ouvre `Presentations/Seance_7_Tendances_Projet_Final.pptx`.
- *"On a couvert les fondamentaux, IAM, réseau, DevSecOps, conformité, incident response. Aujourd'hui : ce qui arrive demain et votre projet final."*
- **Distribue** la fiche `github_repo/fiches/Fiche_Seance_7_Projet_Final.md`.

> **Ton support :** `Seance_7_Tendances_Projet_Final.md`

---

### BLOC 2 : Théorie — Tendances 2026+ (35 min)
**Durée :** 09h10 - 09h45

**Ce que tu fais :**
- **Multi-cloud et souveraineté** : pourquoi les entreprises diversifient, les enjeux de portabilité.
- **Identity-first security** : l'identité remplace le périmètre réseau comme nouveau périmètre de sécurité.
- **Confidential computing** : chiffrement des données même en cours de traitement (TEE, enclaves).
- **IA augmentée pour le SecOps** : SOC automatisé, threat hunting assisté par IA, réduction du MTTR.
- **Quantum-safe cryptography** : se préparer à la menace quantique.

---

### BLOC 3 : Théorie — Certifications et carrière (10 min)
**Durée :** 09h45 - 09h55

**Ce que tu fais :**
- Présente les 7 certifications pertinentes :
  - **CCSK** (CSA) — entrée de gamme Cloud Security
  - **CCSP** (ISC2) — niveau avancé
  - **AWS Security Specialty** — spécifique AWS
  - **AZ-500** — spécifique Azure
  - **CompTIA Security+** — généraliste
  - **CISSP** — senior/management
  - **CEH** — ethical hacking
- Conseille un parcours : Security+ → CCSK → CCSP ou AWS Security Specialty.

---

### BLOC 4 : Présentation du projet final et critères (10 min)
**Durée :** 09h55 - 10h05

**Ce que tu fais :**
- Explique le projet final (détails dans la fiche et le dernier slide) :
  - **Architecture sécurisée Cloud (30%)** : concevoir une architecture complète
  - **Matrice de risques (20%)** : identifier et évaluer les risques
  - **Narrative de conformité (20%)** : démontrer la conformité RGPD/NIS2
  - **Présentation orale (30%)** : soutenance devant la classe
- Deadline, format attendu, critères de notation détaillés.

---

### BLOC 5 : Pause café (15 min)
**Durée :** 10h05 - 10h20

---

### BLOC 6 : Lab Veille Sécurité — Analyse de CVE (40 min)
**Durée :** 10h20 - 11h00

**Ce que tu fais :**
- Dis aux étudiants d'ouvrir `github_repo/lab-07-veille/README.md`.

**Étape 1 — Recherche (20 min) :**
1. Chaque étudiant (ou binôme) choisit un CVE récent ou un incident Cloud majeur de l'actualité.
2. Ils remplissent `github_repo/lab-07-veille/fiche_analyse_cve.md` :
   - Identification du CVE (numéro, date, score CVSS)
   - Produits affectés
   - Description technique de la vulnérabilité
   - Impact (confidentialité, intégrité, disponibilité)
   - Remédiation (patch, mitigation, workaround)
   - Lien avec les concepts du cours

**Étape 2 — Présentations orales (20 min) :**
1. Chaque étudiant/binôme présente son analyse en **3 minutes max**.
2. Les autres étudiants évaluent avec `github_repo/lab-07-veille/grille_evaluation_pairs.md` :
   - Clarté technique (1-5)
   - Analyse d'impact (1-5)
   - Qualité de la remédiation (1-5)
   - Lien avec le cours (1-5)
   - Respect du temps (1-5)

---

### BLOC 7 : Travail sur le projet final (1h)
**Durée :** 11h00 - 12h00

**Ce que tu fais :**
- Les étudiants ouvrent `github_repo/fiches/Fiche_Seance_7_Projet_Final.md` et commencent à travailler sur leur projet.
- Tu circules dans la salle pour répondre aux questions, guider les choix d'architecture, valider les approches.
- Les groupes doivent au minimum :
  1. Choisir leur scénario (entreprise fictive, secteur, contraintes).
  2. Commencer le schéma d'architecture.
  3. Identifier les 5 principaux risques.

---

### BLOC 8 : Examen blanc (optionnel, 30 min)
**Durée :** 12h00 - 12h30

- Si tu as le temps, distribue `Supports_Complementaires/Examen_Final_Sujet_Type.md` comme entraînement.
- L'examen complet fait 2h (40 pts théorie + 60 pts pratique). Tu peux sélectionner une partie pour un examen blanc de 30 min.
- Sinon, donne-le en devoir maison pour que les étudiants s'entraînent.

---

### BLOC 9 : Clôture du cours (15 min)
**Durée :** 12h30 - 12h45

- Récapitulatif des 7 séances : *"On a couvert de la donnée à l'IA, des fondamentaux aux tendances futures."*
- Rappel de la deadline du projet final.
- Recommandations de lecture : `Supports_Complementaires/Bibliographie_Complete.md`.
- Mot de fin : *"La sécurité Cloud n'est pas un état, c'est un processus continu. Ce que vous avez appris ici, c'est la fondation."*

---
---

## ÉVALUATION FINALE

### Barème global du cours (suggestion)

| Composante | Poids | Fichier source |
|-----------|-------|----------------|
| QCM séance 1 | 5% | `QCM_Evaluation_Seance_1.md` |
| QCM séance 2 | 5% | `QCM_Evaluation_Seance_2.md` |
| QCM séances 3-7 | 10% | `QCM_Evaluation_Seances_3_a_7.md` |
| Participation aux labs | 10% | Fiches de réponse des labs |
| Fiches étudiants complétées | 10% | 7 fiches rendues |
| Examen final | 30% | `Examen_Final_Sujet_Type.md` |
| Projet final | 30% | `Fiche_Seance_7_Projet_Final.md` |

### Organisation de l'examen final

- **Durée :** 2 heures
- **Fichier :** `Supports_Complementaires/Examen_Final_Sujet_Type.md`
- **Structure :** 40 points de théorie (QCM + questions ouvertes) + 60 points de pratique (scénarios d'incidents, design d'architecture, audit de conformité)
- **Documents autorisés :** fiches étudiants complétées (les 7 fiches qu'ils ont remplies pendant le cours)

---

## RÉCAPITULATIF — QUOI UTILISER QUAND

| Tu veux... | Ouvre ce fichier |
|------------|------------------|
| Préparer ton cours | `Seance_X_*.md` (notes markdown à la racine) |
| Faire la théorie en classe | `Presentations/Seance_X_*.pptx` (vidéoprojecteur) |
| Faire pratiquer les étudiants | `github_repo/fiches/Fiche_Seance_X_*.md` (imprimé) |
| Lancer un lab technique | `github_repo/lab-0X-*/README.md` (les étudiants suivent) |
| Évaluer en fin de séance | `Supports_Complementaires/QCM_*.md` (imprimé) |
| Enrichir avec des cas réels | `Supports_Complementaires/Etudes_de_Cas_Detaillees.md` |
| Donner des lectures | `Supports_Complementaires/Bibliographie_Complete.md` |
| Faire l'examen final | `Supports_Complementaires/Examen_Final_Sujet_Type.md` |
| Setup technique des labs | `github_repo/.devcontainer/` (GitHub Codespaces) |
| Commandes lab séance 4 | `Labs/Seance_4_commandes_lab.sh` (copier-coller) |

---

> **Dernière astuce :** Imprime ce guide et garde-le avec toi pendant chaque cours. Il te dit exactement quoi ouvrir, quoi distribuer et quoi dire à chaque instant.
