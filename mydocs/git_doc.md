# Guide Git & GitHub — Mémo de travail

Ce document résume les commandes essentielles pour sauvegarder, synchroniser et partager le projet `projetai` entre plusieurs ordinateurs.

---

## 1. Configuration initiale (1 seule fois par PC)
Enregistre la signature dans le fichier caché `~/.gitconfig` (aucun mot de passe n'est stocké ici).

```bash
# Définir l'identité
git config --global user.name "hprzeta"
git config --global user.email "hprzeta@protonmail.com"

# Vérifier la configuration actuelle
git config --global --list
```

---

## 2. Initialiser un nouveau dépôt local
À exécuter une seule fois à la racine du projet (`~/projetai`).

```bash
git init                 # Crée le dossier caché .git
git branch -M main       # Renomme la branche principale en "main"
```

---

## 3. Filtrer les fichiers inutiles (`.gitignore`)
Le fichier `.gitignore` à la racine empêche Git de suivre les fichiers compilés, temporaires ou trop lourds.

* **Exemples de règles :**
  * `myexos/01-dev-env/hello` (binaire Rust)
  * `*.js` (fichiers compilés TypeScript)
  * `*.swp` (fichiers temporaires d'éditeur nano/vim)
  * `__pycache__/` (cache Python)
  * `*.pt`, `*.pth`, `*.safetensors` (modèles IA)

```bash
# Retirer un fichier déjà ajouté par erreur (sans le supprimer du disque)
git rm --cached nom_du_fichier
```

---

## 4. Le flux quotidien (Local ➔ Distant)

| Étape | Commande | Portée | Action |
| :--- | :--- | :--- | :--- |
| **1. Vérifier** | `git status` | Local | Affiche les fichiers modifiés (rouge) et prêts (vert). |
| **2. Préparer** | `git add .` | Local | Ajoute tous les fichiers modifiés dans la zone de préparation (*Staging*). |
| **3. Sauvegarder** | `git commit -m "Message"` | Local | Crée un point de sauvegarde (*snapshot*) dans l'historique `.git`. |
| **4. Envoyer** | `git push` | Distant | Envoie les commits locaux vers GitHub. |

---

## 5. Lier un dépôt GitHub et premier envoi
Après avoir créé un dépôt vide sur GitHub :

```bash
# Ajouter l'adresse du dépôt distant (raccourci "origin")
git remote add origin https://github.com

# Vérifier le lien distant
git remote -v

# Premier envoi (l'option -u mémorise la branche pour les prochains "git push")
git push -u origin main
```

---

## 6. Travailler depuis un autre PC (Perso / Travail)

```bash
# 1. Récupérer le projet pour la première fois sur un nouveau PC
git clone https://github.com

# 2. Mettre à jour son dossier local avant de recommencer à coder
git pull
```

---

## 7. Historique et branches (Expérimentations)

```bash
# Voir l'historique des commits en format compact
git log --oneline

# Voir le détail d'un commit précis
git show --stat <hash>

# Créer une branche pour tester sans casser "main"
git checkout -b nom-de-la-branche

# Revenir sur la branche principale et fusionner
git checkout main
git merge nom-de-la-branche
```
