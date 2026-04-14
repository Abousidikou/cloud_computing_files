# QCM — Séances 3 à 7 : Évaluation complète
## 40 questions | Durée : 1h | Master 1 MASSI

---

# SÉANCE 3 — Sécurité des Infrastructures et Réseaux Cloud (8 questions)

### Q1. Quelle est la différence principale entre un Security Group et un NACL dans AWS ?
- [ ] A. Le SG est stateless, le NACL est stateful
- [ ] B. Le SG est stateful et au niveau instance, le NACL est stateless et au niveau subnet
- [ ] C. Ils sont identiques
- [ ] D. Le NACL ne supporte que les règles Allow

<details><summary>Réponse</summary>**B** — Le Security Group est stateful (le retour est automatique) au niveau de l'instance. Le NACL est stateless (il faut des règles in ET out) au niveau du subnet.</details>

---

### Q2. Un VPC Endpoint de type "Interface" (PrivateLink) : (Plusieurs réponses)
- [ ] A. Crée une ENI dans votre subnet avec une IP privée
- [ ] B. Permet d'accéder aux services AWS sans passer par Internet
- [ ] C. Est gratuit comme les Gateway Endpoints
- [ ] D. Peut être protégé par une Endpoint Policy

<details><summary>Réponse</summary>**A, B, D** — Les Interface Endpoints sont payants (contrairement aux Gateway Endpoints pour S3/DynamoDB qui sont gratuits).</details>

---

### Q3. L'Envelope Encryption dans AWS KMS fonctionne ainsi :
- [ ] A. La CMK chiffre directement toutes les données
- [ ] B. La CMK génère une Data Key qui chiffre les données, et la CMK chiffre la Data Key
- [ ] C. Les données ne sont jamais chiffrées, seuls les métadonnées le sont
- [ ] D. Chaque fichier utilise la même clé de chiffrement

<details><summary>Réponse</summary>**B** — La CMK ne quitte jamais le HSM. Elle génère/chiffre des Data Keys qui, elles, chiffrent les données. Cela permet de chiffrer de grands volumes sans surcharger KMS.</details>

---

### Q4. Le Confidential Computing protège les données :
- [ ] A. Au repos uniquement
- [ ] B. En transit uniquement
- [ ] C. En usage (en mémoire pendant le traitement)
- [ ] D. Contre les catastrophes naturelles

<details><summary>Réponse</summary>**C** — Le Confidential Computing utilise des TEE (Trusted Execution Environments) pour protéger les données pendant leur traitement en mémoire, même contre le Cloud provider.</details>

---

### Q5. BYOK (Bring Your Own Key) signifie :
- [ ] A. Le provider génère et gère la clé pour vous
- [ ] B. Vous importez votre propre clé dans le KMS du provider
- [ ] C. Vous gardez la clé hors du Cloud (le provider n'y a jamais accès)
- [ ] D. Vous n'utilisez pas de chiffrement

<details><summary>Réponse</summary>**B** — En BYOK, vous importez votre clé dans le KMS du provider. En HYOK (Hold Your Own Key), vous la gardez hors du Cloud via un External Key Store.</details>

---

### Q6. IMDSv2 (Instance Metadata Service v2) améliore la sécurité par rapport à IMDSv1 en :
- [ ] A. Chiffrant les métadonnées
- [ ] B. Exigeant un token de session (PUT request) avant d'accéder aux métadonnées
- [ ] C. Supprimant complètement le service de métadonnées
- [ ] D. Ajoutant un mot de passe

<details><summary>Réponse</summary>**B** — IMDSv2 exige un token de session obtenu via une requête PUT avec un TTL, ce qui bloque les attaques SSRF qui ne peuvent pas effectuer cette étape préliminaire.</details>

---

### Q7. AWS Shield Advanced offre par rapport à Shield Standard : (Plusieurs réponses)
- [ ] A. Protection DDoS L7 avancée
- [ ] B. Accès au DDoS Response Team (DRT) 24/7
- [ ] C. Cost protection (crédits si scaling dû à DDoS)
- [ ] D. Chiffrement automatique des données
- [ ] E. Dashboard de visibilité détaillé

<details><summary>Réponse</summary>**A, B, C, E** — Shield Advanced ne concerne pas le chiffrement (D). Il offre une protection renforcée L3-L7, une équipe dédiée, une protection contre les coûts de scaling, et une meilleure visibilité.</details>

---

### Q8. Dans une architecture réseau Cloud sécurisée, les bases de données doivent être placées dans :
- [ ] A. Un subnet public avec une IP publique pour faciliter l'accès
- [ ] B. Un subnet privé/isolé, sans accès direct depuis Internet
- [ ] C. Le même subnet que le serveur web
- [ ] D. Un VPC séparé sans aucune connectivité

<details><summary>Réponse</summary>**B** — Les bases de données doivent être dans un subnet privé/isolé, accessibles uniquement depuis le subnet application via des Security Groups restrictifs. Pas d'accès public.</details>

---

# SÉANCE 4 — Sécurité DevSecOps et CI/CD (8 questions)

### Q9. Le "Shift Left" en DevSecOps signifie :
- [ ] A. Déplacer la sécurité vers la fin du cycle de développement
- [ ] B. Intégrer la sécurité le plus tôt possible dans le cycle de développement
- [ ] C. Utiliser uniquement des outils open source
- [ ] D. Supprimer les tests de sécurité

<details><summary>Réponse</summary>**B** — "Shift Left" = déplacer la sécurité vers la gauche (le début) du pipeline. Le coût de correction d'une vulnérabilité est 100x plus élevé en production qu'en développement.</details>

---

### Q10. Quel type d'outil analyse le code source SANS l'exécuter pour détecter des vulnérabilités ?
- [ ] A. DAST (Dynamic Application Security Testing)
- [ ] B. SAST (Static Application Security Testing)
- [ ] C. IAST (Interactive Application Security Testing)
- [ ] D. WAF

<details><summary>Réponse</summary>**B** — SAST analyse le code source statiquement. DAST teste l'application en cours d'exécution. IAST combine les deux approches. Le WAF protège en production.</details>

---

### Q11. Un SBOM (Software Bill of Materials) est :
- [ ] A. Un outil de déploiement
- [ ] B. Une liste exhaustive de tous les composants logiciels d'une application
- [ ] C. Un type de chiffrement
- [ ] D. Un format de fichier Docker

<details><summary>Réponse</summary>**B** — Le SBOM liste tous les composants (dépendances, librairies, versions) d'un logiciel, permettant de tracer les vulnérabilités et les licences. Formats standards : SPDX et CycloneDX.</details>

---

### Q12. L'incident xz-utils (2024) a démontré :
- [ ] A. Que les logiciels propriétaires sont toujours plus sûrs
- [ ] B. Qu'un attaquant peut passer des années à gagner la confiance d'un mainteneur open source pour injecter une backdoor
- [ ] C. Que les outils de scanning détectent toujours les backdoors
- [ ] D. Que Linux est invulnérable

<details><summary>Réponse</summary>**B** — L'attaquant "Jia Tan" a passé ~2 ans à contribuer au projet xz-utils pour devenir co-mainteneur et insérer une backdoor SSH. C'est une attaque socio-technique sophistiquée.</details>

---

### Q13. Dans un Dockerfile sécurisé, quelles pratiques sont recommandées ? (Plusieurs réponses)
- [ ] A. Utiliser une image de base minimale (slim/distroless)
- [ ] B. Exécuter en tant que root pour plus de permissions
- [ ] C. Utiliser un multi-stage build
- [ ] D. Pinner l'image par digest SHA-256
- [ ] E. Stocker les secrets en variables ENV

<details><summary>Réponse</summary>**A, C, D** — Jamais root (B) ni secrets en ENV (E). Images minimales, multi-stage pour réduire la surface, et pin par digest pour l'immutabilité.</details>

---

### Q14. `pull_request_target` dans GitHub Actions est dangereux parce que :
- [ ] A. Il est plus lent que `pull_request`
- [ ] B. Il exécute le code du PR avec les secrets et permissions du repo cible
- [ ] C. Il ne fonctionne pas avec les forks
- [ ] D. Il ne supporte pas Docker

<details><summary>Réponse</summary>**B** — `pull_request_target` s'exécute dans le contexte du repo cible (avec ses secrets). Si on checkout le code du PR (fork potentiellement malveillant), ce code a accès aux secrets → "Pwn Request".</details>

---

### Q15. SLSA Level 3 exige :
- [ ] A. Rien — c'est le niveau le plus bas
- [ ] B. Un build service durci avec provenance non-falsifiable
- [ ] C. Uniquement de la documentation
- [ ] D. Un audit annuel

<details><summary>Réponse</summary>**B** — SLSA L3 exige un build service durci qui empêche la modification du processus de build et génère une provenance non-falsifiable. C'est une protection contre la compromission du build service.</details>

---

### Q16. Cosign (Sigstore) permet de :
- [ ] A. Chiffrer les images conteneurs
- [ ] B. Signer et vérifier les images conteneurs de manière keyless
- [ ] C. Scanner les vulnérabilités des images
- [ ] D. Déployer les images automatiquement

<details><summary>Réponse</summary>**B** — Cosign signe les images conteneurs en utilisant OIDC (identité du signataire) et enregistre la signature dans Rekor (transparency log). Pas de clé à gérer (keyless).</details>

---

# SÉANCE 5 — Sécurité des Données et Conformité (8 questions)

### Q17. La différence entre pseudonymisation et anonymisation au sens du RGPD est :
- [ ] A. Il n'y a aucune différence
- [ ] B. La pseudonymisation est réversible (données encore personnelles), l'anonymisation est irréversible (hors scope RGPD)
- [ ] C. L'anonymisation est réversible, la pseudonymisation non
- [ ] D. Les deux sortent du scope du RGPD

<details><summary>Réponse</summary>**B** — La pseudonymisation (Art. 4(5) RGPD) est réversible avec des informations supplémentaires → les données restent personnelles. L'anonymisation correctement réalisée est irréversible → hors scope RGPD.</details>

---

### Q18. Selon le RGPD, en cas de data breach, dans quel délai faut-il notifier l'autorité de contrôle (CNIL) ?
- [ ] A. 24 heures
- [ ] B. 72 heures
- [ ] C. 30 jours
- [ ] D. Aucun délai — quand c'est pratique

<details><summary>Réponse</summary>**B** — L'article 33 du RGPD impose la notification à l'autorité de contrôle dans les 72 heures suivant la prise de connaissance de la violation, sauf si la violation n'est pas susceptible d'engendrer un risque pour les droits et libertés.</details>

---

### Q19. NIS2 impose : (Plusieurs réponses)
- [ ] A. La responsabilité personnelle des dirigeants pour la cybersécurité
- [ ] B. Une notification d'incident préliminaire en 24h
- [ ] C. L'évaluation des risques fournisseurs (dont Cloud)
- [ ] D. L'utilisation obligatoire d'AWS
- [ ] E. Le MFA comme mesure technique

<details><summary>Réponse</summary>**A, B, C, E** — NIS2 responsabilise les dirigeants, impose des délais de notification courts, exige l'évaluation de la supply chain et des mesures techniques comme le MFA. Aucun provider spécifique n'est imposé (D).</details>

---

### Q20. SecNumCloud v3.2 exige : (Plusieurs réponses)
- [ ] A. La localisation des données en UE
- [ ] B. La soumission au droit européen uniquement
- [ ] C. La protection contre les lois extraterritoriales (CLOUD Act)
- [ ] D. L'utilisation gratuite du service
- [ ] E. Un actionnariat non contrôlé par une entité non-européenne

<details><summary>Réponse</summary>**A, B, C, E** — SecNumCloud v3.2 ajoute des critères de souveraineté : localisation UE, droit UE, protection extraterritoriale, et indépendance capitalistique. La gratuité (D) n'est pas une exigence.</details>

---

### Q21. DORA (Digital Operational Resilience Act) s'applique à :
- [ ] A. Toutes les entreprises de l'UE
- [ ] B. Le secteur financier et ses fournisseurs ICT critiques
- [ ] C. Uniquement les entreprises américaines
- [ ] D. Uniquement les Cloud providers

<details><summary>Réponse</summary>**B** — DORA cible spécifiquement le secteur financier (banques, assurances, etc.) ET leurs fournisseurs ICT critiques, y compris les Cloud providers qui les servent.</details>

---

### Q22. Un SOC 2 Type II est préférable à un Type I parce que :
- [ ] A. Il est moins cher
- [ ] B. Il évalue le fonctionnement effectif des contrôles sur une période (6-12 mois), pas juste leur design
- [ ] C. Il est obligatoire légalement
- [ ] D. Il couvre plus de critères

<details><summary>Réponse</summary>**B** — Le Type I évalue la conception des contrôles à un instant T. Le Type II évalue leur efficacité opérationnelle sur une période, prouvant qu'ils fonctionnent réellement et de manière continue.</details>

---

### Q23. La tokenisation se distingue du chiffrement en ce que :
- [ ] A. Le token a une relation mathématique avec la donnée originale
- [ ] B. Le token n'a AUCUNE relation mathématique avec la donnée — seul le Token Vault permet de retrouver l'original
- [ ] C. La tokenisation est irréversible
- [ ] D. Le chiffrement est plus simple

<details><summary>Réponse</summary>**B** — Contrairement au chiffrement (transformation mathématique réversible avec la clé), le token est un identifiant aléatoire sans relation avec la donnée. Seul le Token Vault stocke le mapping token ↔ donnée.</details>

---

### Q24. Pour héberger des données de santé en France pour le compte d'un tiers, quelle certification est OBLIGATOIRE ?
- [ ] A. ISO 27001
- [ ] B. SOC 2
- [ ] C. HDS (Hébergement de Données de Santé)
- [ ] D. PCI DSS

<details><summary>Réponse</summary>**C** — La certification HDS est obligatoire en France (Art. L.1111-8 du Code de la Santé Publique) pour tout hébergeur de données de santé pour le compte d'un tiers.</details>

---

# SÉANCE 6 — Détection, Réponse aux Incidents et IA (8 questions)

### Q25. Un CNAPP combine : (Plusieurs réponses)
- [ ] A. CSPM (Cloud Security Posture Management)
- [ ] B. CWPP (Cloud Workload Protection Platform)
- [ ] C. CIEM (Cloud Infrastructure Entitlement Management)
- [ ] D. CRM (Customer Relationship Management)
- [ ] E. Attack Path Analysis

<details><summary>Réponse</summary>**A, B, C, E** — CNAPP = convergence CSPM + CWPP + CIEM + API Security + Attack Path Analysis + Data Security. Le CRM (D) est un outil commercial sans rapport.</details>

---

### Q26. La valeur ajoutée principale de l'Attack Path Analysis dans un CNAPP est :
- [ ] A. Scanner les vulnérabilités plus rapidement
- [ ] B. Corréler des findings individuels pour révéler des chaînes d'attaque critiques
- [ ] C. Remplacer les tests de pénétration
- [ ] D. Générer des rapports PDF

<details><summary>Réponse</summary>**B** — L'Attack Path Analysis identifie comment des findings individuels (chacun "moyen" isolément) se combinent en chaînes d'attaque critiques (ex: S3 public → credentials → admin access → données PII).</details>

---

### Q27. AWS CloudTrail capture :
- [ ] A. Le contenu des fichiers S3
- [ ] B. Les appels API AWS (management events)
- [ ] C. Le trafic réseau entre instances
- [ ] D. Les emails des utilisateurs

<details><summary>Réponse</summary>**B** — CloudTrail enregistre les appels API AWS (qui a fait quoi, quand, depuis où). Les Data Events (S3 GetObject, Lambda Invoke) sont optionnels et payants. Le trafic réseau (C) est capturé par VPC Flow Logs.</details>

---

### Q28. Lors d'un incident Cloud, quelle est la PREMIÈRE action de containment pour un compte IAM compromis ?
- [ ] A. Supprimer le compte
- [ ] B. Révoquer toutes les sessions actives et désactiver les Access Keys
- [ ] C. Éteindre toutes les instances EC2
- [ ] D. Appeler AWS Support

<details><summary>Réponse</summary>**B** — Révoquer les sessions et désactiver les clés rend immédiatement les credentials inutilisables. Supprimer le compte (A) détruirait les preuves. Les EC2 (C) ne sont pas nécessairement liées. Le support (D) prend du temps.</details>

---

### Q29. Le SOAR (Security Orchestration, Automation and Response) est essentiel dans le Cloud parce que :
- [ ] A. Les attaquants automatisent leurs attaques — le temps de réponse humain est insuffisant
- [ ] B. Il remplace complètement l'équipe sécurité
- [ ] C. Il est gratuit
- [ ] D. Il est obligatoire légalement

<details><summary>Réponse</summary>**A** — Entre le leak d'une clé et son exploitation, il peut s'écouler moins de 5 minutes. Le SOAR automatise les premières actions (containment, collecte de preuves, notification), l'humain prend le relais pour l'investigation.</details>

---

### Q30. Le Prompt Injection indirect est plus dangereux que le direct parce que :
- [ ] A. Il est plus rapide
- [ ] B. L'instruction malveillante est cachée dans des données que le LLM traite (emails, documents), pas dans le prompt utilisateur
- [ ] C. Il ne concerne que les chatbots
- [ ] D. Il utilise plus de tokens

<details><summary>Réponse</summary>**B** — En injection indirecte, l'attaquant cache des instructions dans des contenus que le LLM va ingérer (email, page web, document). L'utilisateur ne voit pas l'injection, et le LLM exécute les instructions cachées.</details>

---

### Q31. Stratus Red Team est un outil pour :
- [ ] A. Gérer les tickets d'incident
- [ ] B. Simuler des attaques Cloud (AWS, Azure, GCP) pour tester les détections
- [ ] C. Déployer des applications
- [ ] D. Chiffrer les données

<details><summary>Réponse</summary>**B** — Stratus Red Team (par Datadog) permet de simuler des techniques d'attaque MITRE ATT&CK sur AWS, Azure et GCP pour vérifier que les détections fonctionnent correctement.</details>

---

### Q32. La chaîne de preuves (Chain of Custody) en forensics Cloud implique : (Plusieurs réponses)
- [ ] A. Horodater chaque action d'investigation
- [ ] B. Calculer les hashes SHA-256 des artefacts collectés
- [ ] C. Stocker les preuves dans un compte isolé en lecture seule
- [ ] D. Supprimer les logs pour libérer de l'espace
- [ ] E. Activer CloudTrail Log File Validation

<details><summary>Réponse</summary>**A, B, C, E** — La chain of custody exige l'horodatage, l'intégrité (hashes), l'isolation des preuves, et la validation de l'intégrité des logs. Supprimer les logs (D) est exactement ce qu'il ne faut PAS faire.</details>

---

# SÉANCE 7 — Tendances et Stratégie (8 questions)

### Q33. Les algorithmes post-quantiques standardisés par le NIST en 2024 incluent : (Plusieurs réponses)
- [ ] A. ML-KEM (ex-CRYSTALS-Kyber) pour l'échange de clés
- [ ] B. ML-DSA (ex-CRYSTALS-Dilithium) pour la signature
- [ ] C. RSA-4096 (version renforcée)
- [ ] D. SLH-DSA (ex-SPHINCS+) pour la signature stateless

<details><summary>Réponse</summary>**A, B, D** — Le NIST a standardisé ML-KEM (FIPS 203), ML-DSA (FIPS 204) et SLH-DSA (FIPS 205). RSA-4096 (C) est un algorithme classique qui sera vulnérable aux ordinateurs quantiques.</details>

---

### Q34. Le Platform Engineering améliore la sécurité en :
- [ ] A. Éliminant tous les développeurs
- [ ] B. Fournissant des plateformes internes avec des guardrails sécurité intégrés par défaut
- [ ] C. Interdisant tout déploiement Cloud
- [ ] D. Ajoutant plus d'audits manuels

<details><summary>Réponse</summary>**B** — Le Platform Engineering crée des "golden paths" sécurisés : les développeurs déploient via des templates pré-sécurisés. La sécurité est intégrée par design, pas ajoutée après.</details>

---

### Q35. Le benchmark d'investissement en sécurité Cloud par rapport au budget Cloud total est généralement de :
- [ ] A. 1-2%
- [ ] B. 10-15%
- [ ] C. 50%
- [ ] D. 100%

<details><summary>Réponse</summary>**B** — Le benchmark recommandé est 10-15% du budget Cloud alloué à la sécurité, réparti entre outils/licences (30%), RH (35%), services (20%) et projets d'amélioration (15%).</details>

---

### Q36. La certification CCSP (Certified Cloud Security Professional) est :
- [ ] A. Une certification AWS uniquement
- [ ] B. La certification de référence internationale en sécurité Cloud, délivrée par ISC²
- [ ] C. Une certification gratuite et sans prérequis
- [ ] D. Uniquement valable en Europe

<details><summary>Réponse</summary>**B** — Le CCSP est la certification de référence en Cloud Security, délivrée par ISC². Elle exige 5 ans d'expérience (dont 1 en Cloud) et couvre 6 domaines : architecture, design, opérations, legal, compliance, etc.</details>

---

### Q37. Le MTTD (Mean Time to Detect) cible recommandé pour un SOC Cloud mature est :
- [ ] A. < 1 heure
- [ ] B. < 1 semaine
- [ ] C. < 1 mois
- [ ] D. Pas de cible nécessaire

<details><summary>Réponse</summary>**A** — Un SOC Cloud mature vise un MTTD < 1h pour les incidents critiques. Pour contexte, la moyenne de l'industrie est encore de 197 jours (IBM Cost of a Data Breach), ce qui montre l'écart à combler.</details>

---

### Q38. La stratégie "Harvest now, decrypt later" justifie :
- [ ] A. D'attendre que les ordinateurs quantiques existent pour réagir
- [ ] B. De commencer la migration vers la cryptographie post-quantique dès maintenant
- [ ] C. De ne pas chiffrer les données
- [ ] D. D'utiliser uniquement des Cloud privés

<details><summary>Réponse</summary>**B** — Des adversaires collectent dès maintenant des données chiffrées pour les déchiffrer plus tard avec des ordinateurs quantiques. Les données à longue durée de vie (secrets d'État, brevets, données médicales) doivent être protégées dès maintenant.</details>

---

### Q39. Dans une architecture serverless, le principal vecteur d'attaque est :
- [ ] A. L'exploitation de l'OS de la Lambda
- [ ] B. L'injection d'événements (event injection) via les triggers (SQS, S3, API Gateway)
- [ ] C. Le DDoS physique du datacenter
- [ ] D. Le vol de disques durs

<details><summary>Réponse</summary>**B** — En serverless, il n'y a pas d'OS à attaquer (A). Le principal vecteur est l'injection via les sources d'événements : chaque trigger (S3, SQS, API Gateway, etc.) est un point d'entrée potentiel que l'attaquant peut manipuler.</details>

---

### Q40. Pour une roadmap sécurité Cloud de 18 mois, la première phase (mois 1-3) devrait prioriser :
- [ ] A. L'IA et l'automatisation avancée
- [ ] B. Les fondations : audit, MFA, CloudTrail, GuardDuty, quick wins
- [ ] C. La certification ISO 27001
- [ ] D. Le remplacement de tous les outils existants

<details><summary>Réponse</summary>**B** — Les 3 premiers mois doivent établir les fondations : audit de l'existant, activation des services de base (logging, détection), MFA obligatoire, et correction des quick wins. L'IA (A) et la certification (C) viennent dans les phases suivantes.</details>

---

## Barème global (40 questions)
- 36-40 : Excellent (A) | 28-35 : Bon (B) | 20-27 : Suffisant (C) | < 20 : Insuffisant (D)
