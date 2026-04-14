# Lab 01 — Reconnaissance OSINT d'une Infrastructure Cloud

## Objectif
Découvrir la surface d'exposition Cloud d'une organisation fictive en utilisant
des outils et techniques OSINT (Open Source Intelligence), puis mapper les
trouvailles sur les vecteurs d'attaque du cours.

## Contexte
Vous êtes pentesteur mandaté par **MediCloud Corp**, une startup santé qui héberge
son infrastructure sur AWS. Le client vous demande une reconnaissance passive
(sans scanner actif) pour identifier ce qui est visible depuis Internet.

**Domaine cible (fictif) :** `medicloud-corp.example.com`

> **IMPORTANT — Éthique :** Ce lab utilise uniquement des données fictives et des
> démonstrations d'outils. Ne scannez JAMAIS une cible réelle sans autorisation écrite.

## Durée
30 minutes d'exercice + 15 minutes de restitution

---

## Exercice 1 — Reconnaissance DNS et sous-domaines (10 min)

### 1a. Énumération DNS
```bash
# Interroger les enregistrements DNS publics
dig medicloud-corp.example.com ANY
nslookup -type=MX medicloud-corp.example.com

# Découvrir les sous-domaines via Certificate Transparency
# Outil en ligne : https://crt.sh
# Rechercher : %.medicloud-corp.example.com
```

### 1b. Identifier les services Cloud
À partir des résultats DNS, répondez :

| Question | Votre réponse |
|----------|---------------|
| Le domaine pointe-t-il vers un CDN (CloudFront, Cloudflare) ? | |
| Y a-t-il des CNAME vers des services AWS (s3, elb, rds) ? | |
| Le MX indique-t-il un service SaaS (Google Workspace, O365) ? | |
| Des sous-domaines exposent-ils des environnements internes (dev, staging, admin) ? | |

### 1c. Risque de subdomain takeover
```bash
# Vérifier si des CNAME pointent vers des services désactivés
# Exemple : un CNAME vers un bucket S3 supprimé = takeover possible
# Outil : https://github.com/EdOverflow/can-i-take-over-xyz
```
> Un CNAME `docs.medicloud-corp.example.com → medicloud-docs.s3.amazonaws.com`
> mais le bucket n'existe plus. Quel est le risque ? Comment l'exploiter ?

---

## Exercice 2 — Recherche d'assets Cloud exposés (10 min)

### 2a. Buckets S3 publics
```bash
# Tester l'existence et l'accès public de buckets S3
# Patterns courants à tester :
aws s3 ls s3://medicloud-corp --no-sign-request 2>&1
aws s3 ls s3://medicloud-corp-backup --no-sign-request 2>&1
aws s3 ls s3://medicloud-corp-dev --no-sign-request 2>&1
aws s3 ls s3://medicloud-corp-logs --no-sign-request 2>&1
aws s3 ls s3://medicloud-corp-uploads --no-sign-request 2>&1
```

> **Note pédagogique :** Ces buckets n'existent pas. L'objectif est de comprendre
> la méthodologie. En pentest réel, on utilise des outils comme `cloud_enum`.

### 2b. Google Dorks pour fuites Cloud
```
# Recherches Google (démonstration)
site:github.com "medicloud-corp" password OR secret OR api_key
site:pastebin.com "medicloud-corp"
site:trello.com "medicloud-corp"
"medicloud-corp" filetype:env
"medicloud-corp" filetype:pem
"AKIA" "medicloud"
```

### Livrable exercice 2
Listez les types d'informations sensibles trouvables par ces techniques :

| Technique OSINT | Information potentielle | Risque (C, I ou D) | Vecteur MITRE ATT&CK |
|-----------------|------------------------|---------------------|----------------------|
| DNS enumeration | | | |
| Certificate Transparency | | | |
| S3 bucket guessing | | | |
| GitHub dorks | | | |
| Google dorks | | | |

---

## Exercice 3 — Analyse d'une exposition réelle simulée (10 min)

Voici les résultats fictifs d'une reconnaissance sur MediCloud Corp.
Analysez-les et évaluez les risques.

### Données découvertes

```
=== DNS ===
medicloud-corp.example.com          → A 52.84.123.45 (CloudFront)
api.medicloud-corp.example.com      → CNAME api-prod-1234.eu-west-1.elb.amazonaws.com
staging.medicloud-corp.example.com  → CNAME ec2-34-245-67-89.eu-west-1.compute.amazonaws.com
admin.medicloud-corp.example.com    → CNAME d1abc2def3ghij.cloudfront.net
docs.medicloud-corp.example.com    → CNAME medicloud-docs.s3-website-eu-west-1.amazonaws.com
mail.medicloud-corp.example.com    → MX 10 aspmx.l.google.com

=== Certificate Transparency (crt.sh) ===
*.medicloud-corp.example.com
jenkins.medicloud-corp.example.com
grafana.medicloud-corp.example.com
vault.medicloud-corp.example.com

=== S3 (accès public) ===
medicloud-corp-public    → ListBucket OK (132 objets)
  ├── logo.png
  ├── brochure-2025.pdf
  └── backup-db-20250315.sql.gz   ← CRITIQUE

=== GitHub ===
Repo: medicloud-corp/infra-terraform (privé, mais un fork public existe)
Commit abc1234: "fix: remove hardcoded AWS keys" (les clés sont dans l'historique)
```

### Questions d'analyse

1. **Classez les 5 trouvailles par criticité** (Critique / Haute / Moyenne / Basse) et justifiez :

| # | Trouvaille | Criticité | Justification |
|---|-----------|-----------|---------------|
| 1 | | | |
| 2 | | | |
| 3 | | | |
| 4 | | | |
| 5 | | | |

2. **Mapping MITRE ATT&CK** : Pour chaque trouvaille, indiquez la tactique et technique associée.

3. **Responsabilité partagée** : Pour chaque trouvaille, qui est responsable — le client ou le provider Cloud ?

4. **Remédiations** : Proposez une action corrective immédiate et un contrôle préventif pour chaque trouvaille.

---

## Corrigé — Points clés attendus

<details>
<summary>Cliquer pour révéler le corrigé</summary>

### Trouvailles par criticité

| # | Trouvaille | Criticité | Justification |
|---|-----------|-----------|---------------|
| 1 | Backup BDD dans S3 public | **Critique** | Fuite de données potentiellement sensibles (santé) |
| 2 | AWS keys dans l'historique Git | **Critique** | Accès complet au compte AWS possible |
| 3 | Jenkins/Grafana/Vault exposés | **Haute** | Surface d'attaque sur des outils critiques |
| 4 | Staging sur EC2 avec IP publique | **Moyenne** | Environnement probablement moins sécurisé |
| 5 | Subdomain docs → S3 website | **Moyenne** | Risque de takeover si le bucket est supprimé |

### Responsabilité
- **TOUT est côté client** : configuration S3, gestion des secrets, exposition des services, hygiène Git
- Le provider (AWS) fournit les mécanismes (S3 Block Public Access, IAM, VPC) mais c'est au client de les activer

### Remédiations prioritaires
1. Supprimer immédiatement le backup SQL du bucket public + activer S3 Block Public Access
2. Révoquer les AWS keys exposées + rotation + scanner tout l'historique Git avec `truffleHog`
3. Placer Jenkins/Grafana/Vault derrière un VPN ou un bastion
4. Déplacer le staging dans un subnet privé
5. Supprimer le CNAME orphelin ou recréer le bucket

</details>

---

## Critères d'évaluation

| Critère | Points |
|---------|--------|
| Identification des assets exposés | /5 |
| Classification correcte des risques | /5 |
| Mapping MITRE ATT&CK | /5 |
| Remédiations proposées | /5 |
