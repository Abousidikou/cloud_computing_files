# EXAMEN FINAL — SUJET TYPE
## Sécurité des Systèmes d'Information et Cloud Computing
## Master 1 MASSI | Durée : 2h | Documents autorisés : NON

---

## PARTIE A — Questions de cours (40 points — 20 questions x 2 pts)

### A1. (2 pts)
Expliquez le modèle de responsabilité partagée dans le Cloud. Donnez un exemple concret où la confusion entre les responsabilités du provider et du client a conduit à un incident de sécurité.

### A2. (2 pts)
Citez et expliquez 3 des 7 principes du Zero Trust selon le NIST SP 800-207.

### A3. (2 pts)
Quelle est la différence entre IMDSv1 et IMDSv2 sur AWS EC2 ? Pourquoi IMDSv2 est-il plus sécurisé ?

### A4. (2 pts)
Expliquez le principe de l'Envelope Encryption dans AWS KMS. Pourquoi ne pas chiffrer directement les données avec la CMK (Customer Master Key) ?

### A5. (2 pts)
Qu'est-ce qu'un SBOM (Software Bill of Materials) ? Citez 2 formats standards et 2 cas d'usage.

### A6. (2 pts)
Expliquez la différence entre SAST, DAST et SCA dans le contexte du DevSecOps. Pour chaque type, citez un outil.

### A7. (2 pts)
Qu'est-ce que le Prompt Injection indirect ? Donnez un scénario d'attaque concret.

### A8. (2 pts)
Distinguez pseudonymisation et anonymisation au sens du RGPD. Laquelle sort du scope du RGPD et pourquoi ?

### A9. (2 pts)
Citez 3 obligations de DORA (Digital Operational Resilience Act) concernant la relation avec les Cloud providers.

### A10. (2 pts)
Qu'est-ce qu'un CNAPP ? Citez les composants qu'il intègre et expliquez l'avantage de l'Attack Path Analysis.

### A11. (2 pts)
Expliquez le JIT (Just-In-Time) Access dans le contexte du PAM. Pourquoi est-il préférable aux accès privilégiés permanents ?

### A12. (2 pts)
Pourquoi FIDO2/WebAuthn est-il résistant au phishing, contrairement aux codes TOTP ou SMS ?

### A13. (2 pts)
Qu'est-ce que le "Harvest now, decrypt later" et quelles mesures devez-vous prendre dès maintenant ?

### A14. (2 pts)
Dans une architecture Kubernetes, citez 3 mécanismes de sécurité à appliquer au niveau du Pod et expliquez pourquoi.

### A15. (2 pts)
Qu'est-ce que SecNumCloud v3.2 ? Quelle est la différence majeure avec la v3.1 ?

### A16. (2 pts)
Expliquez le concept de Workload Identity Federation. Quel avantage a-t-il par rapport aux Access Keys statiques ?

### A17. (2 pts)
Citez les 5 Trust Service Criteria de SOC 2. Lequel est obligatoire ?

### A18. (2 pts)
Qu'est-ce que le SLSA Framework ? Décrivez les 4 niveaux.

### A19. (2 pts)
Lors d'un incident de sécurité impliquant une fuite de données personnelles dans le Cloud, quels sont vos obligations au titre du RGPD (articles 33 et 34) ?

### A20. (2 pts)
Citez 5 sources de logs AWS essentielles pour la détection d'incidents et expliquez brièvement ce que chacune capture.

---

## PARTIE B — Étude de cas (30 points)

### Contexte

**EduTech SA** est une startup française de 80 employés qui développe une plateforme d'apprentissage en ligne pour les universités européennes. La plateforme est utilisée par 50 000 étudiants et 3 000 enseignants dans 8 pays de l'UE.

**Architecture actuelle :**
- Frontend : React, hébergé sur Vercel (CDN global, entreprise US)
- Backend : Node.js sur AWS ECS Fargate (eu-west-3, Paris)
- Base de données : AWS RDS PostgreSQL (eu-west-3)
- Stockage des fichiers pédagogiques : AWS S3 (eu-west-3)
- Vidéos : Transcoding sur AWS + stockage S3 + diffusion via CloudFront
- Authentification : Firebase Auth (Google, US)
- Emails : Mailgun (entreprise US)
- Paiement : Stripe (pour les abonnements premium)
- Analytics : Mixpanel (SaaS US)
- CI/CD : GitHub Actions
- Monitoring : New Relic (SaaS US)
- Communication interne : Slack

**Données traitées :**
- Données personnelles étudiants : nom, prénom, email, université, pays, notes, progression
- Données personnelles enseignants : identité, spécialité, historique de connexion
- Données de paiement : traitées par Stripe (EduTech ne stocke pas les numéros de carte)
- Contenus pédagogiques : propriété intellectuelle des universités
- Vidéos de cours : propriété des enseignants
- Logs d'activité : qui accède à quoi, quand

**Situation :**
EduTech vient de lever 5M€ et doit se préparer à scaler (objectif : 500 000 utilisateurs dans 20 pays). Le board demande un audit de sécurité et un plan de mise en conformité avant la prochaine phase de croissance.

---

### B1. Analyse de conformité RGPD (10 pts)

a) (3 pts) Identifiez les rôles RGPD dans ce scénario : qui est responsable de traitement ? Sous-traitant ? Sous-traitant ultérieur ? Justifiez.

b) (3 pts) Identifiez au moins 5 problèmes de conformité RGPD dans l'architecture actuelle. Pour chaque problème, citez l'article du RGPD concerné et proposez une solution.

c) (2 pts) Une AIPD (Analyse d'Impact relative à la Protection des Données) est-elle obligatoire ? Justifiez en citant les critères de l'article 35 du RGPD.

d) (2 pts) EduTech découvre qu'un employé a accidentellement rendu public un bucket S3 contenant les notes de 10 000 étudiants pendant 72 heures. Décrivez la procédure exacte à suivre (qui notifier, dans quels délais, avec quel contenu).

---

### B2. Architecture sécurisée (10 pts)

a) (4 pts) Proposez une architecture Cloud sécurisée cible pour EduTech à 500 000 utilisateurs. Produisez un schéma d'architecture incluant :
- La segmentation réseau (VPC, subnets)
- Les mécanismes de chiffrement
- La gestion des identités et accès
- Le monitoring et la détection
- La protection contre les attaques (DDoS, WAF)

b) (3 pts) Détaillez votre stratégie IAM :
- Comment gérez-vous l'authentification des 500 000 utilisateurs finaux ?
- Comment gérez-vous les accès des 80 employés d'EduTech aux services Cloud ?
- Comment sécurisez-vous le pipeline CI/CD ?

c) (3 pts) Proposez une stratégie DevSecOps pour EduTech :
- Quels outils de scanning intégrez-vous dans le pipeline ?
- Comment gérez-vous les secrets ?
- Comment assurez-vous la sécurité des conteneurs ?

---

### B3. Stratégie et roadmap (10 pts)

a) (4 pts) Proposez une roadmap de sécurisation en 3 phases (3 mois, 6 mois, 12 mois) adaptée à une startup de 80 personnes avec un budget limité. Pour chaque phase, identifiez :
- Les actions prioritaires
- Les outils recommandés (privilégier l'open source quand possible)
- Les ressources humaines nécessaires
- Les livrables/KPIs

b) (3 pts) EduTech doit se conformer à NIS2 (en tant que fournisseur de services numériques dans l'éducation). Identifiez les 5 obligations NIS2 les plus impactantes pour EduTech et proposez un plan d'action pour chacune.

c) (3 pts) Le CTO demande : "Faut-il migrer vers un Cloud souverain européen ou rester sur AWS ?". Rédigez une note argumentée (avantages, inconvénients, recommandation) en considérant :
- Les aspects techniques
- Les aspects réglementaires (RGPD, NIS2, souveraineté des données universitaires)
- Les aspects financiers
- La réalité opérationnelle d'une startup

---

## PARTIE C — Question de réflexion (10 points)

### Choisissez UN sujet parmi les deux proposés :

**Sujet 1 : "L'IA va-t-elle remplacer les analystes SOC ?"**
En vous appuyant sur les concepts vus en cours (SIEM, SOAR, AI-augmented security, OWASP Top 10 LLM), argumentez de manière structurée. Considérez les opportunités, les limites et les risques. Illustrez avec des exemples concrets.

**Sujet 2 : "Le Cloud souverain européen est-il une utopie ?"**
En vous appuyant sur SecNumCloud, EUCS, le CLOUD Act, le Data Privacy Framework et la réalité du marché Cloud, argumentez de manière structurée. Considérez les dimensions technique, économique, politique et géopolitique.

---

## BARÈME RÉCAPITULATIF

| Partie | Points | Durée recommandée |
|--------|--------|-------------------|
| A — Questions de cours | 40 pts | 40 min |
| B — Étude de cas | 30 pts | 60 min |
| C — Réflexion | 10 pts | 20 min |
| **TOTAL** | **80 pts (note sur 20)** | **2h** |

**Critères d'évaluation :**
- Exactitude des connaissances techniques
- Pertinence et réalisme des recommandations
- Capacité à argumenter et justifier
- Qualité de la rédaction et de la structuration
- Lien avec la pratique professionnelle

---

## CORRIGÉ INDICATIF — Éléments de réponse pour B1.a

**Responsable de traitement :**
- **Les universités** sont responsables de traitement pour les données de leurs étudiants et enseignants (elles décident des finalités : gestion pédagogique, notation, suivi)
- **EduTech SA** peut être co-responsable de traitement (Art. 26 RGPD) si elle participe aux décisions sur les finalités (ex: analytics, amélioration du produit)
- Pour les données de paiement : **EduTech est RT** (elle décide de collecter des paiements)

**Sous-traitant :**
- **EduTech SA** est sous-traitant des universités pour le traitement des données pédagogiques
- **AWS** est sous-traitant d'EduTech

**Sous-traitants ultérieurs :**
- Vercel, Firebase (Google), Mailgun, Stripe, Mixpanel, New Relic, GitHub — tous sont des sous-traitants ultérieurs
- Un DPA (Data Processing Agreement) doit exister avec CHACUN d'entre eux
- Les universités doivent avoir approuvé la liste des sous-traitants ultérieurs (Art. 28 RGPD)
