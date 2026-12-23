# Devoir Kubernetes — DevOps avancé (M2 / Ingénieur 2, ISI Dakar)

## Informations de l'étudiant

| Champ | Information |
|---|---|
| Nom et prénom | Mohamed NAFSATA |
| Matricule | 411-26-3017/51 |
| Établissement | ISI Dakar |
| Filière | Génie Logiciel |
| Classe indiquée sur la carte | M1GLcs |
| Année académique | 2025-2026 |
| Cluster utilisé | Rancher Desktop / Docker Desktop |
| Empreinte n° 1 (début) |  |
| Empreinte n° 2 (après reconstruction)  |

## Dépôt GitHub

**Lien du dépôt :**  
https://github.com/Nasfata/devoir-k8s-depot-etudiant

**Compte GitHub :** Nasfata

> Le sujet complet (consignes, exercices, barème) est fourni par l'enseignant.  
> Ce dépôt contient les scripts dont vous avez besoin. **Ne modifiez pas `scripts/`.**

---

## Démarrer

Terminal **bash** obligatoire : WSL2 (Ubuntu) sous Windows, `bash` sous macOS, terminal standard sous Linux.

Kubernetes doit être activé dans Rancher Desktop (recommandé) ou Docker Desktop.

### 1. Cloner le dépôt

```bash
git clone https://github.com/Nasfata/devoir-k8s-depot-etudiant.git
cd devoir-k8s-depot-etudiant
```

### 2. Configurer Git

```bash
git config user.name "Mohamed NAFSATA"
git config user.email "nafsatam1gl2026@groupeisi.com"
```

### 3. Démarrer le journal de session

```bash
script -q preuves/session.log
```

Le journal est obligatoire et doit rester ouvert pendant les travaux.

### 4. Charger les paramètres personnels

```bash
source scripts/params.sh '411-26-3017/51'
```

Cette commande charge les paramètres personnels et configure l'invite personnalisée.

### 5. Préparer le cluster Kubernetes

```bash
./scripts/setup-cluster.sh
```

Cette commande prépare notamment la StorageClass et le metrics-server.

### 6. Créer le namespace

```bash
kubectl apply -f k8s/00-namespace.yaml
```

### 7. Générer la première empreinte

```bash
./scripts/empreinte.sh 1
```

Conserver le résultat pour compléter le tableau des informations de l'étudiant.

---

## Reconstruction (fin de l'exercice 3)

À la fin de l'exercice 3, effectuer la reconstruction du namespace :

```bash
kubectl delete ns $NS --wait
```

Recréer ensuite le namespace et appliquer les configurations :

```bash
kubectl apply -f k8s/00-namespace.yaml && bash k8s/02-secret.sh && kubectl apply -f k8s/
```

Générer la deuxième empreinte :

```bash
./scripts/empreinte.sh 2
```

Les deux empreintes permettront de comparer l'état initial et l'état après reconstruction.

Vous pouvez commiter depuis le journal. À la fin, tapez `exit` pour fermer le journal, puis faites le dernier commit.

---

## Organisation du dépôt

| Dossier | Contenu |
|---|---|
| `scripts/` | Scripts fournis (paramètres, préparation, empreinte, panne) |
| `k8s/` | **Vos** manifestes, un fichier par exercice, préfixés : `00-`, `01-`, `02-`, `10-`, `20-`, `30-`, `40-`, `41-`, `50-`, `60-` |
| `preuves/` | Journaux `session-*.log`, `empreinte-s*.txt`, `charge.log`, `chronologie.md` |
| `rapport/` | `rapport-<matricule>.pdf` (captures + réponses) |

---

## Règles de commit

- Au moins **un commit par exercice**, message `exN : …`, poussé immédiatement (`git push`).
- Poussez régulièrement : seuls les commits poussés pendant le créneau comptent.
- Aucun mot de passe ni jeton dans le dépôt.
- Le dernier commit porte le tag `rendu` :

```bash
git tag rendu
git push --tags
```

---

## Informations Git

- **Étudiant :** Mohamed NAFSATA
- **GitHub :** Nasfata
- **Dépôt :** devoir-k8s-depot-etudiant
- **Branche principale :** main
- **E-mail Git :** nafsatam1gl2026@groupeisi.com

