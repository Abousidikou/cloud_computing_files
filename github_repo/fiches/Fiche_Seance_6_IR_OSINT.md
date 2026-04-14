# FICHE ÉTUDIANT — SÉANCE 6
## Détection, Réponse aux Incidents, OSINT et IA

**Nom :** _______________________ **Date :** _______________

---

### 1. ATELIER — SIMULATION D'INCIDENT CLOUD

**Classification de l'incident :**
- Sévérité : ☐ P1 (critique) ☐ P2 (élevé) ☐ P3 (moyen) ☐ P4 (faible)
- Justification : ________________________________________________

**Timeline MITRE ATT&CK :**

| Heure | Événement | Tactique MITRE | Technique (ID) |
|:-----:|-----------|---------------|:--------------:|
| 08:30 | Console login sans MFA depuis IP russe | | |
| 08:32 | Création d'une nouvelle Access Key | | |
| 08:35 | Attach AdministratorAccess | | |
| 08:37 | Création utilisateur svc-monitoring-agent | | |
| 08:40 | Lancement 10x p3.16xlarge (2 régions) | | |
| 08:45 | GetObject massif sur S3 PII (2.3 GB) | | |
| 08:50 | StopLogging sur CloudTrail | | |
| 08:55 | DeleteTrail sur le backup trail | | |

**5 actions de containment (avec commandes CLI) :**

| # | Action | Commande AWS CLI |
|:-:|--------|-----------------|
| 1 | | `aws iam ` |
| 2 | | `aws iam ` |
| 3 | | `aws iam ` |
| 4 | | `aws cloudtrail ` |
| 5 | | `aws ec2 ` |

**Notification CNIL obligatoire ?** ☐ Oui ☐ Non
- Justification (citez l'article RGPD) : _____________________________
- Délai : ________
- Contenu de la notification : _____________________________________

---

### 2. OSINT — APPLICATION À VOTRE ORGANISATION

**Ce que l'attaquant peut trouver sur vous (sources ouvertes) :**

| Source OSINT | Ce qu'on peut trouver | Risque |
|--------------|--------------------|--------|
| LinkedIn | | |
| Shodan | | |
| GitHub/GitLab public | | |
| DNS / WHOIS | | |
| Google Dorks | | |

---

### 3. IA ET SÉCURITÉ

**3 usages défensifs de l'IA en cybersécurité :**
1. ________________________________________________________________
2. ________________________________________________________________
3. ________________________________________________________________

**3 risques de l'IA (OWASP LLM Top 10) :**
1. ________________________________________________________________
2. ________________________________________________________________
3. ________________________________________________________________

**Prompt Injection indirect — expliquez le scénario :**
________________________________________________________________
________________________________________________________________

---

### 4. CE QUE JE RETIENS

________________________________________________________________
________________________________________________________________
________________________________________________________________
