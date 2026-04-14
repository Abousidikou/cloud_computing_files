# Lab 06 — Simulation d'Incident Response Cloud

## Objectif
Analyser des logs CloudTrail d'un incident réel, construire la timeline,
proposer les actions de containment, et rédiger le rapport d'incident.

## Contexte
Vous êtes l'équipe SOC de "TechCorp". Lundi matin à 08:42, votre SIEM alerte
sur des activités suspectes sur le compte AWS de production.

## Instructions

1. Ouvrez `cloudtrail_logs.json` — ce sont les 11 événements de l'incident
2. Remplissez la `fiche_reponse.md` — c'est votre livrable
3. Travaillez en groupe (15 min analyse + 15 min restitution)

## Aide-mémoire MITRE ATT&CK Cloud

| Tactique | ID | Exemples |
|----------|-----|---------|
| Initial Access | TA0001 | Valid Accounts (T1078) |
| Execution | TA0002 | Cloud API (T1059) |
| Persistence | TA0003 | Create Account (T1136) |
| Privilege Escalation | TA0004 | Account Manipulation (T1098) |
| Defense Evasion | TA0005 | Disable Cloud Logs (T1562.008) |
| Credential Access | TA0006 | Steal Tokens (T1528) |
| Collection | TA0009 | Data from Cloud Storage (T1530) |
| Exfiltration | TA0010 | Transfer to Cloud Account (T1537) |
| Impact | TA0040 | Resource Hijacking (T1496) |

## Commandes AWS CLI utiles (pour la partie containment)

```bash
# Désactiver une Access Key
aws iam update-access-key --user-name USERNAME --access-key-id AKIAXXXX --status Inactive

# Supprimer un utilisateur backdoor
aws iam delete-user --user-name USERNAME

# Appliquer une politique de deny total
aws iam put-user-policy --user-name USERNAME --policy-name DenyAll \
  --policy-document '{"Version":"2012-10-17","Statement":[{"Effect":"Deny","Action":"*","Resource":"*"}]}'

# Réactiver CloudTrail
aws cloudtrail start-logging --name TRAIL_NAME

# Créer un snapshot EBS (préserver les preuves)
aws ec2 create-snapshot --volume-id vol-xxx --description "IR forensics"
```
