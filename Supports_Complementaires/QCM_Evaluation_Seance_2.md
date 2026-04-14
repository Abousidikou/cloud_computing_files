# QCM — Séance 2 : Gestion des Identités, des Accès et Zero Trust
## 20 questions | Durée : 30 min | Master 1 MASSI

---

### Question 1
**Dans AWS IAM, quelle est la règle d'évaluation quand une politique "Allow" et une politique "Deny" s'appliquent à la même action ?**

- [ ] A. Allow l'emporte car il est évalué en dernier
- [ ] B. Deny explicite l'emporte TOUJOURS sur Allow
- [ ] C. C'est aléatoire
- [ ] D. La politique la plus récente l'emporte

<details>
<summary>Réponse</summary>

**B. Deny explicite l'emporte TOUJOURS sur Allow**

C'est un principe fondamental d'IAM AWS : un Deny explicite est prioritaire sur tout Allow, quel que soit l'endroit où il est défini (SCP, identity policy, resource policy, permission boundary).
</details>

---

### Question 2
**Qu'est-ce qu'un "Permission Boundary" dans AWS IAM ?**

- [ ] A. Un firewall réseau
- [ ] B. Une politique qui définit les permissions MAXIMALES qu'une entité IAM peut avoir
- [ ] C. Une politique qui accorde des permissions supplémentaires
- [ ] D. Un groupe de sécurité

<details>
<summary>Réponse</summary>

**B. Une politique qui définit les permissions MAXIMALES qu'une entité IAM peut avoir**

Un Permission Boundary agit comme un plafond : même si une identity policy accorde "s3:*", le Permission Boundary peut limiter à "s3:GetObject" uniquement. L'intersection des deux s'applique.
</details>

---

### Question 3
**Les identités non-humaines (NHI) dans le Cloud incluent : (Plusieurs réponses)**

- [ ] A. Service Accounts
- [ ] B. API Keys
- [ ] C. Administrateurs système
- [ ] D. Workload Identities
- [ ] E. CI/CD pipeline identities

<details>
<summary>Réponse</summary>

**A, B, D et E**

Les NHI englobent toutes les identités machines : service accounts, API keys, workload identities, tokens CI/CD. Les administrateurs système (C) sont des identités humaines.
</details>

---

### Question 4
**Quel protocole est préféré pour la fédération d'identités entre GitHub Actions et AWS (Workload Identity Federation) ?**

- [ ] A. SAML 2.0
- [ ] B. LDAP
- [ ] C. OIDC (OpenID Connect)
- [ ] D. Kerberos

<details>
<summary>Réponse</summary>

**C. OIDC (OpenID Connect)**

GitHub Actions utilise OIDC pour obtenir des tokens éphémères auprès d'AWS STS (AssumeRoleWithWebIdentity), éliminant le besoin de stocker des Access Keys statiques.
</details>

---

### Question 5
**Le modèle Zero Trust repose sur quel principe fondamental ?**

- [ ] A. Faire confiance au réseau interne et ne pas faire confiance au réseau externe
- [ ] B. Ne jamais faire confiance, toujours vérifier, quel que soit l'emplacement réseau
- [ ] C. Faire confiance aux utilisateurs authentifiés une fois pour toute la session
- [ ] D. Remplacer tous les firewalls par des VPN

<details>
<summary>Réponse</summary>

**B. Ne jamais faire confiance, toujours vérifier, quel que soit l'emplacement réseau**

"Never trust, always verify" — chaque requête est authentifiée, autorisée et chiffrée, indépendamment de sa provenance (réseau interne ou externe).
</details>

---

### Question 6
**Le NIST SP 800-207 définit combien de principes pour le Zero Trust ?**

- [ ] A. 3
- [ ] B. 5
- [ ] C. 7
- [ ] D. 10

<details>
<summary>Réponse</summary>

**C. 7 principes**

Les 7 tenets du Zero Trust selon NIST 800-207 couvrent : tout est une ressource, communications toujours sécurisées, accès session par session, politique dynamique, monitoring des assets, authentification/autorisation stricte, collecte d'informations pour amélioration.
</details>

---

### Question 7
**BeyondCorp de Google est né suite à quel événement ?**

- [ ] A. La pandémie COVID-19
- [ ] B. L'attaque Aurora (2009)
- [ ] C. Le RGPD
- [ ] D. Le lancement d'AWS

<details>
<summary>Réponse</summary>

**B. L'attaque Aurora (2009)**

Suite à l'Opération Aurora (attaque APT attribuée à la Chine), Google a décidé de ne plus faire confiance à son réseau interne et a développé BeyondCorp, précurseur du Zero Trust moderne.
</details>

---

### Question 8
**La micro-segmentation dans un environnement Kubernetes peut être implémentée via : (Plusieurs réponses)**

- [ ] A. Kubernetes Network Policies
- [ ] B. Calico
- [ ] C. Cilium
- [ ] D. Un VPN traditionnel
- [ ] E. Istio Service Mesh (mTLS)

<details>
<summary>Réponse</summary>

**A, B, C et E**

Les Network Policies K8s, Calico, Cilium et Istio permettent la micro-segmentation à différents niveaux (réseau L3/L4 et application L7). Un VPN traditionnel (D) n'offre pas de micro-segmentation.
</details>

---

### Question 9
**Qu'est-ce que le JIT (Just-In-Time) Access dans le contexte du PAM ?**

- [ ] A. Un accès permanent mais limité en scope
- [ ] B. Un accès privilégié temporaire, accordé à la demande pour une durée limitée
- [ ] C. Un accès automatique basé sur l'horaire de travail
- [ ] D. Un accès d'urgence sans approbation

<details>
<summary>Réponse</summary>

**B. Un accès privilégié temporaire, accordé à la demande pour une durée limitée**

Le JIT Access élimine les accès privilégiés permanents : l'utilisateur demande l'accès, il est approuvé, accordé pour une durée limitée (ex: 2h), puis automatiquement révoqué.
</details>

---

### Question 10
**Azure PIM (Privileged Identity Management) permet de : (Plusieurs réponses)**

- [ ] A. Rendre les rôles privilégiés "eligible" plutôt que "permanent"
- [ ] B. Exiger une justification pour l'activation d'un rôle
- [ ] C. Limiter la durée d'activation d'un rôle
- [ ] D. Supprimer tous les comptes admin
- [ ] E. Exiger le MFA à l'activation

<details>
<summary>Réponse</summary>

**A, B, C et E**

Azure PIM permet de configurer des rôles en mode "eligible" (activation requise), avec MFA, justification et durée limitée. Il ne supprime pas les comptes admin (D) mais rend leur usage contrôlé et audité.
</details>

---

### Question 11
**FIDO2/WebAuthn est résistant au phishing parce que :**

- [ ] A. Il utilise un mot de passe très long
- [ ] B. La clé privée est liée au domaine exact (origin binding)
- [ ] C. Il envoie le mot de passe de manière chiffrée
- [ ] D. Il utilise la biométrie

<details>
<summary>Réponse</summary>

**B. La clé privée est liée au domaine exact (origin binding)**

Un site de phishing (g00gle.com) ne peut pas déclencher l'authenticator lié à google.com. La clé privée ne quitte jamais le device et n'est activée que pour le domaine légitime.
</details>

---

### Question 12
**Quelle est la différence principale entre les Passkeys et les clés de sécurité FIDO2 traditionnelles (YubiKey) ?**

- [ ] A. Les Passkeys sont moins sécurisées
- [ ] B. Les Passkeys sont synchronisées entre devices, les clés physiques non
- [ ] C. Les clés physiques ne supportent pas WebAuthn
- [ ] D. Il n'y a aucune différence

<details>
<summary>Réponse</summary>

**B. Les Passkeys sont synchronisées entre devices, les clés physiques non**

Les Passkeys sont des FIDO2 credentials synchronisés via iCloud Keychain, Google Password Manager, etc. Les clés physiques (YubiKey) gardent la clé privée sur le hardware uniquement (plus sécurisé mais moins pratique).
</details>

---

### Question 13
**Dans le Conditional Access Azure, quel signal N'EST PAS évalué ?**

- [ ] A. L'identité de l'utilisateur et son niveau de risque
- [ ] B. La compliance du device (MDM)
- [ ] C. La localisation géographique
- [ ] D. La couleur du fond d'écran de l'utilisateur
- [ ] E. L'application cible

<details>
<summary>Réponse</summary>

**D. La couleur du fond d'écran de l'utilisateur**

Le Conditional Access évalue l'identité, le device, la localisation, l'application, le risque de session et le réseau. La personnalisation visuelle n'est évidemment pas un signal de sécurité.
</details>

---

### Question 14
**Une politique IAM AWS avec "Action": "*" et "Resource": "*" :**

- [ ] A. Est une bonne pratique pour les développeurs
- [ ] B. Accorde un accès administrateur complet (équivalent root)
- [ ] C. Est bloquée automatiquement par AWS
- [ ] D. Ne fonctionne que pour les comptes root

<details>
<summary>Réponse</summary>

**B. Accorde un accès administrateur complet (équivalent root)**

C'est l'équivalent de la managed policy "AdministratorAccess" et constitue une violation grave du principe du moindre privilège. AWS ne la bloque pas automatiquement (C est faux).
</details>

---

### Question 15
**Quelle est la bonne pratique pour les Access Keys AWS dans un pipeline CI/CD ?**

- [ ] A. Stocker les clés dans les variables d'environnement du CI
- [ ] B. Utiliser des OIDC federation pour obtenir des credentials temporaires
- [ ] C. Hardcoder les clés dans le code
- [ ] D. Partager une seule clé entre tous les pipelines

<details>
<summary>Réponse</summary>

**B. Utiliser des OIDC federation pour obtenir des credentials temporaires**

La Workload Identity Federation via OIDC élimine le besoin de stocker des clés statiques. Le CI/CD obtient des credentials temporaires (15min-12h) via STS AssumeRoleWithWebIdentity.
</details>

---

### Question 16
**Dans une architecture Zero Trust, quel composant prend la décision d'accès ?**

- [ ] A. Le firewall
- [ ] B. Le Policy Engine (moteur de politique)
- [ ] C. Le VPN
- [ ] D. Le DNS

<details>
<summary>Réponse</summary>

**B. Le Policy Engine (moteur de politique)**

Le Policy Engine évalue les signaux (identité, device, contexte, risque) et prend la décision d'accès. Le Policy Enforcement Point (PEP) applique cette décision.
</details>

---

### Question 17
**Une Trust Policy AWS IAM avec "Principal": {"AWS": "*"} signifie :**

- [ ] A. Seuls les utilisateurs du compte peuvent assumer le rôle
- [ ] B. N'importe quel compte AWS dans le monde peut assumer le rôle
- [ ] C. Personne ne peut assumer le rôle
- [ ] D. Seul le compte root peut assumer le rôle

<details>
<summary>Réponse</summary>

**B. N'importe quel compte AWS dans le monde peut assumer le rôle**

C'est une faille critique : le wildcard "*" dans le Principal d'une Trust Policy signifie que n'importe qui avec un compte AWS peut assumer ce rôle. Il faut toujours restreindre à des comptes/rôles spécifiques.
</details>

---

### Question 18
**L'implémentation du Zero Trust dans une entreprise devrait commencer par :**

- [ ] A. Le remplacement complet de l'infrastructure réseau
- [ ] B. L'identité (SSO, MFA, inventaire des accès)
- [ ] C. L'achat du produit Zero Trust le plus cher
- [ ] D. La suppression de tous les VPN du jour au lendemain

<details>
<summary>Réponse</summary>

**B. L'identité (SSO, MFA, inventaire des accès)**

Le Zero Trust est un voyage progressif. La première phase doit adresser l'identité car c'est le fondement : on ne peut pas vérifier ce qu'on n'a pas identifié. Le reste (device trust, réseau, données) vient ensuite.
</details>

---

### Question 19
**Quel pourcentage des breaches implique des credentials privilégiés compromis (statistique souvent citée) ?**

- [ ] A. 20%
- [ ] B. 50%
- [ ] C. 80%
- [ ] D. 100%

<details>
<summary>Réponse</summary>

**C. 80%**

Selon de nombreux rapports (Forrester, Verizon DBIR), environ 80% des data breaches impliquent l'utilisation de credentials privilégiés compromis, soulignant l'importance critique du PAM et du moindre privilège.
</details>

---

### Question 20
**Quel service Azure a remplacé Azure Active Directory en 2023 ?**

- [ ] A. Azure Identity
- [ ] B. Microsoft Entra ID
- [ ] C. Azure IAM
- [ ] D. Microsoft Cloud Identity

<details>
<summary>Réponse</summary>

**B. Microsoft Entra ID**

Azure Active Directory a été renommé Microsoft Entra ID en juillet 2023, dans le cadre de la famille Microsoft Entra qui inclut aussi Entra External ID, Entra Permissions Management, etc.
</details>

---

## Barème
- 18-20 : Excellent | 14-17 : Bon | 10-13 : Suffisant | < 10 : Insuffisant
