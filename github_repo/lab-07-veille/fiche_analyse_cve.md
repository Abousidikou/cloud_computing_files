# FICHE D'ANALYSE DE VULNÉRABILITÉ — LAB 07
## À remplir par chaque groupe

**Groupe :** ___________
**Membres :** ___________
**CVE / Incident assigné :** ___________
**Date :** ___________

---

## 1. IDENTIFICATION

| Champ | Réponse |
|-------|---------|
| Identifiant CVE | CVE-____-_____ |
| Nom courant | |
| Date de publication | |
| Date de découverte | |
| Score CVSS | ___ / 10 |
| Sévérité | ☐ Critique (9.0-10.0) ☐ Haute (7.0-8.9) ☐ Moyenne (4.0-6.9) ☐ Basse (0.1-3.9) |

---

## 2. PRODUIT / SERVICE AFFECTÉ

| Champ | Réponse |
|-------|---------|
| Éditeur / Vendor | |
| Produit | |
| Versions affectées | |
| Versions corrigées | |
| Modèle Cloud concerné | ☐ IaaS ☐ PaaS ☐ SaaS ☐ On-premise ☐ Hybride |
| Composant affecté | ☐ Infrastructure ☐ Application ☐ API ☐ Container ☐ IAM ☐ Autre: ___ |

---

## 3. DESCRIPTION TECHNIQUE

### Type de vulnérabilité
☐ Injection (SQL, NoSQL, Commande)
☐ Authentification / Autorisation bypass
☐ Privilege escalation
☐ Remote Code Execution (RCE)
☐ SSRF (Server-Side Request Forgery)
☐ Supply chain compromise
☐ Container escape
☐ Misconfiguration
☐ Cryptographic weakness
☐ Autre : _______________

### Vecteur d'attaque
```
Décrivez le vecteur d'attaque (comment l'attaquant accède à la vulnérabilité) :



```

### Mécanisme d'exploitation
```
Décrivez pas à pas comment l'exploitation fonctionne :

Étape 1 :
Étape 2 :
Étape 3 :
Étape 4 :
```

### Prérequis d'exploitation
☐ Accès réseau (à distance)
☐ Accès local
☐ Credentials / authentification requise
☐ Interaction de l'utilisateur (clic, ouverture de fichier)
☐ Aucun prérequis (zero-click / non authentifié)
☐ Configuration spécifique requise : _______________

### Complexité d'exploitation
☐ Faible (exploit public disponible, script kiddie)
☐ Moyenne (nécessite des compétences techniques)
☐ Haute (exploit complexe, conditions spécifiques)

---

## 4. IMPACT

### Piliers CIA affectés

| Pilier | Affecté ? | Description de l'impact |
|--------|:---------:|------------------------|
| **Confidentialité** | ☐ Oui ☐ Non | |
| **Intégrité** | ☐ Oui ☐ Non | |
| **Disponibilité** | ☐ Oui ☐ Non | |

### Périmètre de l'impact

| Question | Réponse |
|----------|---------|
| Qui est impacté ? (type d'organisations) | |
| Nombre estimé de victimes / systèmes affectés | |
| Secteurs d'activité touchés | |
| Données compromises (type et volume) | |
| Impact financier estimé | |

### Exploitation dans la nature (In-The-Wild)

| Question | Réponse |
|----------|---------|
| Exploité dans la nature ? | ☐ Oui ☐ Non ☐ Inconnu |
| Date de première exploitation connue | |
| Acteur(s) de menace identifié(s) | |
| Référencé dans CISA KEV ? | ☐ Oui ☐ Non |
| Exploit public disponible ? | ☐ Oui ☐ Non |

---

## 5. MAPPING MITRE ATT&CK

| Champ | Réponse |
|-------|---------|
| Tactique principale | |
| Technique | |
| ID technique | T____ |
| Sous-technique (si applicable) | T____.___  |
| Tactiques secondaires | |

### Chaîne d'attaque complète (Kill Chain)
```
Décrivez comment cette vulnérabilité s'inscrit dans une chaîne d'attaque complète :

1. Reconnaissance :
2. Weaponization :
3. Delivery :
4. Exploitation :
5. Installation :
6. Command & Control :
7. Actions on objectives :
```

---

## 6. REMÉDIATION

### Correctif

| Question | Réponse |
|----------|---------|
| Patch disponible ? | ☐ Oui (version : ______) ☐ Non |
| Date de publication du patch | |
| Workaround disponible ? | ☐ Oui ☐ Non |

### Actions immédiates (< 24h)
```
1.
2.
3.
```

### Actions à court terme (< 1 semaine)
```
1.
2.
3.
```

### Contrôle préventif à long terme
```
Quel contrôle, processus ou outil aurait pu empêcher ou détecter cette vulnérabilité plus tôt ?


```

---

## 7. RESPONSABILITÉ PARTAGÉE

| Question | Réponse |
|----------|---------|
| Qui aurait dû agir ? | ☐ Client Cloud ☐ Provider Cloud ☐ Éditeur tiers ☐ Responsabilité partagée |
| Justification | |
| Quel contrôle du modèle de responsabilité partagée est en jeu ? | |

---

## 8. LIEN AVEC LE COURS

```
En quoi cette CVE/incident illustre les concepts vus en cours ?
(Mentionnez : triade CIA, responsabilité partagée, frameworks MITRE/OWASP/CSA, etc.)



```

---

## 9. SOURCES

| # | Type | Titre | URL |
|---|------|-------|-----|
| 1 | ☐ Primaire ☐ Secondaire | | |
| 2 | ☐ Primaire ☐ Secondaire | | |
| 3 | ☐ Primaire ☐ Secondaire | | |
| 4 | ☐ Primaire ☐ Secondaire | | |

---

## 10. MÉMO POUR LA PRÉSENTATION FLASH (3 min)

Préparez vos notes pour la présentation orale :

**30 sec — Contexte :**
```

```

**1 min — L'attaque (vulgarisé) :**
```

```

**30 sec — Impact :**
```

```

**30 sec — Remédiation :**
```

```

**30 sec — Lien avec le cours :**
```

```
