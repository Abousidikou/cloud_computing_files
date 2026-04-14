# Lab 02 — Audit de Politiques IAM

## Objectif
Analyser 4 politiques IAM AWS vulnérables, identifier les failles, et proposer des corrections.

## Instructions

1. Ouvrez le fichier `policies.json`
2. Pour chaque politique (A, B, C, D), répondez aux questions
3. Proposez une version corrigée de chaque politique
4. Durée : 20 minutes + 10 minutes de restitution

## Commandes utiles (si vous avez un compte AWS)

```bash
# Lister les politiques IAM de votre compte
aws iam list-policies --scope Local

# Voir le détail d'une politique
aws iam get-policy-version --policy-arn ARN --version-id v1

# Utiliser IAM Access Analyzer
aws accessanalyzer list-findings --analyzer-arn ARN
```

## Critères d'évaluation

| Critère | Points |
|---------|--------|
| Identification correcte des failles | /10 |
| Compréhension du risque | /5 |
| Correction proposée | /5 |
