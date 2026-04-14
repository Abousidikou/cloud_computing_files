# Lab 03 — Audit de Configuration avec Prowler

## Objectif
Scanner un compte AWS avec Prowler et analyser les résultats.

## Option A : Avec un compte AWS Free Tier

```bash
# Vérifier vos credentials
aws sts get-caller-identity

# Scan rapide (services critiques uniquement)
prowler aws --service s3 iam ec2 cloudtrail -M csv html

# Le rapport HTML sera généré dans output/
# Ouvrez-le dans votre navigateur
```

## Option B : Sans compte AWS (analyse d'un rapport fourni)

Le professeur fournira un rapport Prowler pré-généré.
Analysez-le et remplissez le tableau ci-dessous.

## Livrable

Pour les 5 findings les plus critiques, documentez :

| # | Service | Finding | Sévérité | Risque | Remediation | Commande CLI |
|---|---------|---------|----------|--------|-------------|-------------|
| 1 | | | | | | |
| 2 | | | | | | |
| 3 | | | | | | |
| 4 | | | | | | |
| 5 | | | | | | |
