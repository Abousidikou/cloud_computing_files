# QCM — Séance 1 : Fondamentaux et Paysage Actuel de la Sécurité Cloud
## 20 questions | Durée : 30 min | Master 1 MASSI

---

### Instructions
- Chaque question peut avoir **une ou plusieurs** bonnes réponses
- Sauf indication contraire, cochez toutes les réponses correctes
- Barème : +1 par bonne réponse complète, 0 si partiellement correct, -0.25 si faux

---

### Question 1
**Dans le modèle de responsabilité partagée, qui est responsable du patching du système d'exploitation dans un déploiement IaaS (ex: EC2) ?**

- [ ] A. Le Cloud provider uniquement
- [ ] B. Le client uniquement
- [ ] C. Responsabilité partagée entre le provider et le client
- [ ] D. Aucun des deux, c'est automatique

<details>
<summary>Réponse</summary>

**B. Le client uniquement**

En IaaS, le client est responsable du système d'exploitation, incluant le patching. Le provider est responsable de l'infrastructure physique et de la couche de virtualisation.
</details>

---

### Question 2
**Quel modèle de service Cloud réduit le plus la surface d'attaque liée à l'infrastructure pour le client ?**

- [ ] A. IaaS
- [ ] B. PaaS
- [ ] C. SaaS
- [ ] D. FaaS / Serverless

<details>
<summary>Réponse</summary>

**D. FaaS / Serverless**

En Serverless, le client ne gère que le code et les données. Le provider gère l'OS, le runtime, le middleware, et l'infrastructure. La surface d'attaque infrastructure est quasi nulle pour le client.
</details>

---

### Question 3
**Parmi les incidents suivants, lequel illustre le mieux une défaillance du modèle de responsabilité partagée côté client ?**

- [ ] A. Une vulnérabilité dans l'hyperviseur du Cloud provider
- [ ] B. Un bucket S3 configuré en accès public par le client
- [ ] C. Une panne du datacenter du provider
- [ ] D. Une faille dans le service de chiffrement KMS du provider

<details>
<summary>Réponse</summary>

**B. Un bucket S3 configuré en accès public par le client**

La configuration des permissions d'accès S3 est de la responsabilité du client. Les options A, C et D relèvent de la responsabilité du provider.
</details>

---

### Question 4
**Quelles sont les caractéristiques du Cloud souverain ? (Plusieurs réponses)**

- [ ] A. Données et traitements localisés dans un pays/région spécifique
- [ ] B. Opéré par une entité soumise uniquement au droit local
- [ ] C. Toujours moins performant que les hyperscalers
- [ ] D. Protection contre les lois extraterritoriales (ex: CLOUD Act)
- [ ] E. Interdit l'utilisation de technologies non-européennes

<details>
<summary>Réponse</summary>

**A, B et D**

Le Cloud souverain vise la localisation des données, la soumission au droit local uniquement, et la protection contre les lois extraterritoriales. Il n'est pas nécessairement moins performant (C est faux), et le modèle "Cloud de confiance" permet d'utiliser des technologies non-européennes sous licence d'un opérateur européen (E est faux).
</details>

---

### Question 5
**Selon l'OWASP Cloud-Native Application Security Top 10, quelle est la menace n°1 ?**

- [ ] A. Injection SQL
- [ ] B. Insecure cloud, container or orchestration configuration
- [ ] C. Broken authentication
- [ ] D. Cross-Site Scripting (XSS)

<details>
<summary>Réponse</summary>

**B. Insecure cloud, container or orchestration configuration**

La misconfiguration est systématiquement identifiée comme la menace n°1 dans les environnements Cloud, car elle est à l'origine de la majorité des breaches Cloud.
</details>

---

### Question 6
**Dans le framework MITRE ATT&CK Cloud, la technique "Impair Defenses: Disable Cloud Logs" correspond à quelle tactique ?**

- [ ] A. Initial Access
- [ ] B. Persistence
- [ ] C. Defense Evasion
- [ ] D. Exfiltration

<details>
<summary>Réponse</summary>

**C. Defense Evasion**

Désactiver les logs Cloud (ex: StopLogging sur CloudTrail) est une technique de Defense Evasion (T1562.008) — l'attaquant cherche à couvrir ses traces.
</details>

---

### Question 7
**L'ISO 27017 est :**

- [ ] A. Un standard de gestion des risques
- [ ] B. Une extension de l'ISO 27002 avec des contrôles spécifiques au Cloud
- [ ] C. Un standard de protection des données personnelles dans le Cloud
- [ ] D. Un framework de certification Cloud obligatoire en Europe

<details>
<summary>Réponse</summary>

**B. Une extension de l'ISO 27002 avec des contrôles spécifiques au Cloud**

L'ISO 27017 fournit des lignes directrices pour les contrôles de sécurité applicables aux services Cloud, en complément de l'ISO 27002. L'ISO 27018 (pas 27017) couvre la protection des données personnelles.
</details>

---

### Question 8
**Le CSA Cloud Controls Matrix (CCM) :**

- [ ] A. Contient 197 contrôles organisés en 17 domaines
- [ ] B. Est un outil d'audit automatisé
- [ ] C. Fournit un mapping avec ISO 27001, NIST et RGPD
- [ ] D. Est obligatoire pour utiliser AWS

<details>
<summary>Réponse</summary>

**A et C**

Le CSA CCM est un référentiel de contrôles (197 contrôles, 17 domaines) avec un mapping vers d'autres standards. Ce n'est pas un outil d'audit (B) et il n'est pas obligatoire (D).
</details>

---

### Question 9
**Dans l'incident Capital One (2019), quelle combinaison de vulnérabilités a été exploitée ?**

- [ ] A. Phishing + malware
- [ ] B. SSRF + rôle IAM trop permissif
- [ ] C. SQL injection + absence de chiffrement
- [ ] D. Zero-day + supply chain attack

<details>
<summary>Réponse</summary>

**B. SSRF + rôle IAM trop permissif**

L'attaquant a exploité une vulnérabilité SSRF pour accéder au service de métadonnées EC2, récupérer les credentials du rôle IAM attaché à l'instance, puis accéder aux données S3 grâce aux permissions excessives de ce rôle.
</details>

---

### Question 10
**Quels CIS Benchmarks sont pertinents pour la sécurité Cloud ? (Plusieurs réponses)**

- [ ] A. CIS AWS Foundations Benchmark
- [ ] B. CIS Azure Foundations Benchmark
- [ ] C. CIS Kubernetes Benchmark
- [ ] D. CIS Windows Server Benchmark
- [ ] E. CIS GCP Foundations Benchmark

<details>
<summary>Réponse</summary>

**A, B, C et E**

Les CIS Benchmarks AWS, Azure, GCP et Kubernetes sont spécifiquement conçus pour la sécurité Cloud. Le CIS Windows Server Benchmark (D) est pertinent pour les OS mais pas spécifiquement pour le Cloud.
</details>

---

### Question 11
**Le NIST SP 800-144 recommande principalement de :**

- [ ] A. Déployer un pare-feu physique dans chaque datacenter Cloud
- [ ] B. Planifier la gouvernance et la sécurité avant d'adopter le Cloud
- [ ] C. Utiliser exclusivement des Cloud privés
- [ ] D. S'assurer que les solutions Cloud respectent les exigences organisationnelles

<details>
<summary>Réponse</summary>

**B et D**

Le NIST SP 800-144 insiste sur la planification préalable et l'adéquation avec les exigences organisationnelles. Il ne recommande ni un type de Cloud spécifique (C) ni des mesures physiques (A).
</details>

---

### Question 12
**Le "Harvest now, decrypt later" fait référence à :**

- [ ] A. Le vol de mots de passe pour les déchiffrer ultérieurement
- [ ] B. La collecte de données chiffrées aujourd'hui pour les déchiffrer avec des ordinateurs quantiques futurs
- [ ] C. Une technique de DLP
- [ ] D. Un type d'attaque par ransomware

<details>
<summary>Réponse</summary>

**B. La collecte de données chiffrées aujourd'hui pour les déchiffrer avec des ordinateurs quantiques futurs**

C'est une menace stratégique qui justifie la migration vers la cryptographie post-quantique dès maintenant pour les données à longue durée de vie.
</details>

---

### Question 13
**Quel service AWS détecte automatiquement les données personnelles (PII) dans les buckets S3 ?**

- [ ] A. GuardDuty
- [ ] B. Inspector
- [ ] C. Macie
- [ ] D. Detective

<details>
<summary>Réponse</summary>

**C. Macie**

Amazon Macie utilise le machine learning pour découvrir et classifier automatiquement les données sensibles (PII, PHI, PCI) stockées dans S3.
</details>

---

### Question 14
**Dans le contexte du Cloud, qu'est-ce que le "Shadow IT" ?**

- [ ] A. Des attaquants qui se cachent dans le Cloud
- [ ] B. L'utilisation de services Cloud non approuvés par l'IT/sécurité
- [ ] C. Un type de chiffrement
- [ ] D. Un service de monitoring Cloud

<details>
<summary>Réponse</summary>

**B. L'utilisation de services Cloud non approuvés par l'IT/sécurité**

Le Shadow IT est un risque majeur : des employés utilisent des services Cloud (Dropbox, ChatGPT, etc.) sans l'approbation de l'organisation, créant des angles morts de sécurité.
</details>

---

### Question 15
**Le modèle "Shared Fate" de Google Cloud diffère du modèle de responsabilité partagée classique en ce que :**

- [ ] A. Google prend toute la responsabilité de la sécurité
- [ ] B. Google se positionne comme co-responsable et fournit des outils pour aider le client
- [ ] C. Le client n'a aucune responsabilité
- [ ] D. C'est strictement identique au modèle AWS

<details>
<summary>Réponse</summary>

**B. Google se positionne comme co-responsable et fournit des outils pour aider le client**

Le "Shared Fate" est une évolution où Google reconnaît que le succès sécuritaire du client est aussi son succès, et investit davantage pour aider le client à sécuriser ses workloads.
</details>

---

### Question 16
**Classez ces modèles de Cloud du PLUS au MOINS de responsabilité pour le client en matière de sécurité :**

- [ ] A. IaaS > PaaS > SaaS > Serverless
- [ ] B. SaaS > PaaS > IaaS > Serverless
- [ ] C. Serverless > SaaS > PaaS > IaaS
- [ ] D. On-Premise > IaaS > PaaS > SaaS

<details>
<summary>Réponse</summary>

**D. On-Premise > IaaS > PaaS > SaaS**

Plus on monte dans l'abstraction, moins le client a de responsabilité directe sur l'infrastructure. L'On-Premise implique la responsabilité totale, tandis qu'en SaaS le client ne gère essentiellement que ses données et ses accès.
</details>

---

### Question 17
**L'attaque sur Snowflake (2024) a été principalement causée par :**

- [ ] A. Une vulnérabilité zero-day dans le produit Snowflake
- [ ] B. Des credentials clients volés combinés à l'absence de MFA obligatoire
- [ ] C. Une attaque DDoS
- [ ] D. Un insider threat chez Snowflake

<details>
<summary>Réponse</summary>

**B. Des credentials clients volés combinés à l'absence de MFA obligatoire**

Plus de 165 organisations ont été affectées parce que leurs credentials Snowflake avaient été volés (infostealers) et que le MFA n'était pas imposé. C'est un cas d'école du modèle de responsabilité partagée : Snowflake offrait le MFA, mais les clients ne l'activaient pas.
</details>

---

### Question 18
**Quel outil open-source permet de scanner automatiquement la configuration AWS contre les CIS Benchmarks ?**

- [ ] A. Nmap
- [ ] B. Prowler
- [ ] C. Metasploit
- [ ] D. Wireshark

<details>
<summary>Réponse</summary>

**B. Prowler**

Prowler est un outil open-source de security assessment pour AWS (et maintenant Azure et GCP) qui vérifie la conformité aux CIS Benchmarks et aux bonnes pratiques de sécurité.
</details>

---

### Question 19
**Quelles informations le service de métadonnées d'une instance EC2 (IMDS) peut-il exposer ? (Plusieurs réponses)**

- [ ] A. L'adresse IP privée de l'instance
- [ ] B. Les credentials temporaires du rôle IAM
- [ ] C. Le contenu des buckets S3
- [ ] D. Le user-data (scripts de démarrage)
- [ ] E. Les clés SSH de l'instance

<details>
<summary>Réponse</summary>

**A, B, D**

L'IMDS (169.254.169.254) expose les métadonnées de l'instance, y compris l'IP, les credentials IAM temporaires et le user-data. Il n'expose pas directement le contenu S3 (C) ni les clés SSH privées (E). C'est pourquoi IMDSv2 est critique — il empêche l'accès via SSRF.
</details>

---

### Question 20
**Quelle est la PREMIÈRE action à effectuer lorsque des AWS Access Keys sont découvertes dans un dépôt GitHub public ?**

- [ ] A. Supprimer le commit contenant les clés de GitHub
- [ ] B. Désactiver/révoquer immédiatement les Access Keys dans AWS
- [ ] C. Lancer une investigation forensique complète
- [ ] D. Notifier le RSSI

<details>
<summary>Réponse</summary>

**B. Désactiver/révoquer immédiatement les Access Keys dans AWS**

La priorité absolue est de rendre les clés inutilisables. Supprimer le commit (A) ne suffit pas car les bots ont déjà détecté les clés en quelques secondes. L'investigation (C) et la notification (D) viennent ensuite.
</details>

---

## Barème
- 18-20 : Excellent — Maîtrise complète
- 14-17 : Bon — Solide compréhension
- 10-13 : Suffisant — Revoir certains concepts
- < 10 : Insuffisant — Revoir l'ensemble de la séance
