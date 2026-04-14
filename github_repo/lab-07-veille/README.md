# Lab 07 — Veille Sécurité Cloud et Analyse de CVE

## Objectif
Apprendre la méthodologie de veille en sécurité Cloud en analysant une vulnérabilité
récente, puis la présenter de manière synthétique à la classe.

## Contexte
La veille sécurité est une compétence essentielle pour tout professionnel de la
cybersécurité. Ce lab vous apprend à identifier, analyser et communiquer rapidement
sur une vulnérabilité Cloud.

## Durée
20 minutes de recherche + 10 minutes de présentations flash (3 min par groupe)

---

## Liste des CVE à analyser

Chaque groupe reçoit une CVE différente. Si vous travaillez seul, choisissez-en une.

| Groupe | CVE / Incident | Thématique |
|--------|---------------|------------|
| A | CVE-2026-3502 — TrueConf zero-day | Supply chain, mise à jour piégée |
| B | Qilin ransomware — Die Linke (mars 2026) | Ransomware, exfiltration politique |
| C | CVE-2024-21626 — Leaky Vessels (runc) | Évasion de conteneur |
| D | Storm-0558 — Microsoft cloud (2023) | Vol de clé de signature Cloud |
| E | MOVEit — CVE-2023-34362 | SQL injection, supply chain |
| F | CVE-2025-44228 — Log4Shell successeur | Exécution de code à distance |
| G | Snowflake breaches (2024) | Credentials volés, absence de MFA |

---

## Exercice — Fiche d'analyse de vulnérabilité (20 min)

### Étape 1 — Recherche (10 min)

Utilisez les sources suivantes pour collecter les informations :

**Sources primaires :**
- NVD (National Vulnerability Database) : https://nvd.nist.gov/
- MITRE CVE : https://cve.mitre.org/
- CISA KEV : https://www.cisa.gov/known-exploited-vulnerabilities-catalog

**Sources secondaires :**
- The Hacker News : https://thehackernews.com/
- BleepingComputer : https://www.bleepingcomputer.com/
- SecurityWeek : https://www.securityweek.com/
- The Record : https://therecord.media/

**Sources techniques :**
- Advisories du vendor (AWS, Microsoft, etc.)
- PoC et analyses sur GitHub
- Blogs de chercheurs (Project Zero, Wiz, etc.)

### Étape 2 — Remplir la fiche (10 min)

```
╔══════════════════════════════════════════════════════════════╗
║              FICHE D'ANALYSE DE VULNÉRABILITÉ               ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  CVE / Nom :  ___________________________________________    ║
║  Date :       ___________________________________________    ║
║  CVSS Score : _____ / 10    Sévérité : ☐ Critique ☐ Haute   ║
║                                        ☐ Moyenne  ☐ Basse   ║
║                                                              ║
║  PRODUIT / SERVICE AFFECTÉ                                   ║
║  Vendor :     ___________________________________________    ║
║  Produit :    ___________________________________________    ║
║  Versions :   ___________________________________________    ║
║  Modèle Cloud concerné : ☐ IaaS  ☐ PaaS  ☐ SaaS  ☐ On-prem║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  DESCRIPTION TECHNIQUE                                       ║
║                                                              ║
║  Type de vulnérabilité :                                     ║
║  ☐ Injection  ☐ Auth bypass  ☐ Privilege escalation          ║
║  ☐ RCE        ☐ SSRF        ☐ Supply chain                  ║
║  ☐ Container escape  ☐ Misconfiguration  ☐ Autre: ____      ║
║                                                              ║
║  Vecteur d'attaque :                                         ║
║  _________________________________________________________   ║
║  _________________________________________________________   ║
║                                                              ║
║  Prérequis d'exploitation :                                  ║
║  ☐ Accès réseau  ☐ Credentials  ☐ Interaction utilisateur   ║
║  ☐ Aucun (zero-click)                                        ║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  IMPACT                                                      ║
║                                                              ║
║  Pilier CIA affecté : ☐ Confidentialité  ☐ Intégrité         ║
║                       ☐ Disponibilité                        ║
║                                                              ║
║  Qui est impacté :    ___________________________________    ║
║  Nombre de victimes : ___________________________________    ║
║  Secteurs touchés :   ___________________________________    ║
║                                                              ║
║  Exploité dans la nature (ITW) : ☐ Oui  ☐ Non               ║
║  Référencé CISA KEV :           ☐ Oui  ☐ Non               ║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  MITRE ATT&CK MAPPING                                       ║
║                                                              ║
║  Tactique :  ____________________________________________    ║
║  Technique : ____________________________________________    ║
║  ID :        T____                                           ║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  REMÉDIATION                                                 ║
║                                                              ║
║  Patch disponible : ☐ Oui (version ______)  ☐ Non           ║
║  Workaround :       _____________________________________    ║
║                                                              ║
║  Actions immédiates :                                        ║
║  1. ____________________________________________________     ║
║  2. ____________________________________________________     ║
║  3. ____________________________________________________     ║
║                                                              ║
║  Contrôle préventif à long terme :                           ║
║  _________________________________________________________   ║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  RESPONSABILITÉ PARTAGÉE                                     ║
║                                                              ║
║  Qui aurait dû agir ?                                        ║
║  ☐ Client Cloud  ☐ Provider Cloud  ☐ Éditeur tiers          ║
║  ☐ Responsabilité partagée                                   ║
║                                                              ║
║  Justification : ________________________________________    ║
║                                                              ║
╠══════════════════════════════════════════════════════════════╣
║                                                              ║
║  SOURCES                                                     ║
║  1. ____________________________________________________     ║
║  2. ____________________________________________________     ║
║  3. ____________________________________________________     ║
║                                                              ║
╚══════════════════════════════════════════════════════════════╝
```

---

## Étape 3 — Présentation flash (3 min par groupe)

### Format de présentation

Chaque groupe présente sa CVE en **3 minutes maximum** avec la structure suivante :

1. **30 sec** — Le contexte : quel produit, quelle date, qui est touché
2. **1 min** — L'attaque : comment ça marche techniquement (vulgarisé)
3. **30 sec** — L'impact : combien de victimes, quelles conséquences
4. **30 sec** — La remédiation : que faire pour se protéger
5. **30 sec** — Le lien avec le cours : quel concept du cours illustre cette CVE

### Grille d'évaluation par les pairs

Chaque groupe évalue les autres présentations :

| Critère | /5 |
|---------|-----|
| Clarté de l'explication technique | |
| Pertinence de l'analyse d'impact | |
| Qualité des remédiations proposées | |
| Lien avec les concepts du cours | |
| Respect du temps (3 min) | |

---

## Bonus — Construire sa veille personnelle

### Sources à suivre (flux RSS, newsletters, réseaux)

| Source | Type | Fréquence | URL |
|--------|------|-----------|-----|
| CERT-FR | Alertes nationales | Quotidien | https://www.cert.ssi.gouv.fr/ |
| CISA Alerts | Alertes US | Quotidien | https://www.cisa.gov/news-events/alerts |
| tl;dr sec | Newsletter | Hebdomadaire | https://tldrsec.com/ |
| CloudSecList | Newsletter Cloud | Hebdomadaire | https://cloudseclist.com/ |
| The Hacker News | Actualités | Quotidien | https://thehackernews.com/ |
| AWS Security Blog | Blog vendor | Variable | https://aws.amazon.com/blogs/security/ |

### Outils de veille automatisée

```bash
# Suivre les nouvelles CVE par mot-clé
# Utiliser l'API NVD (gratuite)
curl -s "https://services.nvd.nist.gov/rest/json/cves/2.0?keywordSearch=aws+cloud&resultsPerPage=5" | \
  python3 -c "
import sys, json
data = json.load(sys.stdin)
for v in data.get('vulnerabilities', []):
    cve = v['cve']
    cve_id = cve['id']
    desc = cve['descriptions'][0]['value'][:100]
    print(f'{cve_id}: {desc}...')
"

# Alertes Google pour votre stack
# Créer des alertes pour : "AWS vulnerability", "Kubernetes CVE", "Cloud breach"
```

---

## Critères d'évaluation

| Critère | Points |
|---------|--------|
| Fiche d'analyse complète et précise | /8 |
| Qualité de la présentation flash | /6 |
| Pertinence du mapping MITRE / CIA / responsabilité | /4 |
| Sources citées et fiabilité | /2 |
