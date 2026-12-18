# Guide Git & GitHub — Mémo de travail

Ce document résume les commandes essentielles pour sauvegarder, synchroniser et partager le projet `RiemannAi_Lab` entre plusieurs ordinateurs.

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
À exécuter une seule fois à la racine du projet (`~/RiemannAi_Lab`).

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
  * `.venv/` (environnement Python, propre à chaque PC)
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
| **2. Préparer** | `git add fichier1 fichier2` | Local | Ajoute les fichiers nommés dans la zone de préparation (*Staging*). `git add .` prend tout : à éviter sur un dépôt public. |
| **3. Sauvegarder** | `git commit -m "Message"` | Local | Crée un point de sauvegarde (*snapshot*) dans l'historique `.git`. |
| **4. Envoyer** | `git push` | Distant | Envoie les commits locaux vers GitHub. |

---

## 5. Lier un dépôt GitHub et premier envoi
Après avoir créé un dépôt vide sur GitHub :

```bash
# Ajouter l'adresse du dépôt distant (raccourci "origin")
git remote add origin https://github.com/hprzeta/RiemannAi_Lab.git

# Vérifier le lien distant
git remote -v

# Premier envoi (l'option -u mémorise la branche pour les prochains "git push")
git push -u origin main
```

---

## 6. Travailler depuis un autre PC (Perso / Travail)

```bash
# 1. Récupérer le projet pour la première fois sur un nouveau PC
git clone https://github.com/hprzeta/RiemannAi_Lab.git

# 2. Mettre à jour son dossier local avant de recommencer à coder
git pull --ff-only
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

---

## 8. Authentification GitHub sur un nouveau PC (`gh` CLI)
GitHub n'accepte plus les mots de passe classiques lors d'un `git push`. L'outil officiel **GitHub CLI (`gh`)** permet de connecter le PC via le navigateur en 4 étapes :

1. **Installer `gh` et lancer la connexion :**
   ```bash
   sudo apt update && sudo apt install -y gh
   gh auth login
   ```
2. **Répondre aux questions dans le terminal :**
   * *Account :* `GitHub.com`
   * *Protocol :* `HTTPS`
   * *Authenticate Git with your GitHub credentials?* `Yes`
   * *Method :* `Login with a web browser`
3. **Valider dans le navigateur :**
   * Copier le **code à 8 caractères** affiché dans le terminal.
   * Ouvrir `https://github.com/login/device`, cliquer sur **Continue**, coller le code et cliquer sur **Authorize github**.
4. **Vérifier le statut de connexion :**
   ```bash
   gh auth status
   ```

---

## 9. Créer, renommer et décrire un dépôt via `gh` CLI
Plutôt que de passer par l'interface web de GitHub, `gh` permet de gérer le dépôt directement depuis le terminal :

```bash
# Créer un dépôt public sur GitHub et pousser le dossier actuel
gh repo create nom_du_depot --public --source=. --remote=origin --push

# Renommer un dépôt existant sur GitHub
gh repo rename NouveauNom --repo hprzeta/AncienNom --yes

# Modifier la description du dépôt sur GitHub
gh repo edit hprzeta/NouveauNom --description "Ma nouvelle description"

# Mettre à jour l'adresse distante (origin) en local après un renommage
git remote set-url origin https://github.com/hprzeta/NouveauNom.git
```

---

## 10. Travailler avec un Fork (`origin` vs `upstream`)
Un **Fork** crée une copie d'un dépôt externe sur son propre compte GitHub tout en conservant un lien vers l'auteur original. Chaque dépôt local reste totalement indépendant.

* **`origin`** : Ton fork personnel (`hprzeta/...`) — où tu envoies tes commits (`git push`).
* **`upstream`** : Le dépôt de l'auteur (`rohitg00/...`) — depuis lequel tu récupères les mises à jour.

```bash
# 1. Forker et cloner un dépôt en une seule commande
gh repo fork rohitg00/ai-engineering-from-scratch --clone

# (Ou si le dossier est déjà cloné en local, le relier au fork)
gh repo fork --remote=true

# 2. Créer sa branche de travail personnelle et la pousser sur son fork
cd ~/ai-engineering-from-scratch
git checkout -b my-progress
git push -u origin my-progress

# 3. Récupérer les mises à jour de l'auteur dans sa branche main
git checkout main
git pull --ff-only upstream main
git push origin main

# 4. Les reporter dans sa branche de travail
git checkout my-progress
git merge main
```

---

## 11. Commandes d'inspection en local (voir ce qui se passe)

```bash
# Voir les lignes exactes ajoutées/supprimées avant de faire "git add"
git diff

# Voir toutes les branches locales, la branche active (*) et leur lien distant
git branch -vv

# Voir les derniers commits avec la liste des fichiers modifiés
git log -n 5 --stat

# Voir le détail ligne par ligne (le diff) des commits passés
git log -p

# Voir le détail complet d'un commit précis (via son code hash)
git show <hash>

# Voir la carte graphique des branches et des liens (HEAD, origin, upstream)
git log -n 5 --oneline --graph --decorate
```

---

## 12. Qu'est-ce qu'une Pull Request (PR) ?
Une **Pull Request (PR)** (« demande de fusion ») permet de proposer des modifications réalisées sur une branche ou un fork afin qu'elles soient relues, commentées, puis intégrées (`Merge`) dans la branche principale d'un projet.

### Flux d'une contribution Open Source :
1. **Forker** le dépôt officiel sur son compte (`origin`).
2. **Créer une branche dédiée** (`git checkout -b fix/ma-correction`) et pousser ses commits (`git push -u origin fix/ma-correction`).
3. **Ouvrir une Pull Request** sur GitHub vers le dépôt officiel (`upstream`).
4. **Relecture & Fusion :** Le mainteneur examine le code et clique sur **Merge** (accepter) ou **Close** (refuser).

> **Note importante :** Ne jamais ouvrir de Pull Request vers l'auteur du cours pour ses fichiers personnels de suivi (comme `PROGRESS.md` sur la branche `my-progress`).

---

## 13. Routine à deux PC (travail / perso)

| Moment | Commande | Pourquoi |
| :--- | :--- | :--- |
| En arrivant | `git pull --ff-only` | Récupère le travail fait sur l'autre PC. |
| En travaillant | `git status` puis `git diff` | Relire avant d'enregistrer. |
| STOP | relire la liste des fichiers | Rien de secret, rien de l'employeur. |
| En partant | `git add`, `git commit`, `git push` | Sans `push`, l'autre PC ne reçoit rien. |

* **Deux dépôts, une branche de travail chacun, la même sur les 2 PC :** `~/RiemannAi_Lab` sur `main`, `~/ai-engineering-from-scratch` sur `my-progress`.
* **Vérifier d'un coup d'œil :** `git -C ~/RiemannAi_Lab branch --show-current && git -C ~/ai-engineering-from-scratch branch --show-current` (attendu : `main`, puis `my-progress`).
* **Côte à côte**, jamais un clone dans un autre (sauf s'il est ignoré, ou en sous-module).
* **Git ne transporte pas** `.venv`, `~/.bashrc`, `~/Modelfile`.
* Si `requirements.txt` a changé : `uv pip install --python .venv/bin/python -r requirements.txt`.

---

## 14. Lire l'état du dépôt

```bash
git status --short   # M = modifié, ?? = nouveau fichier non suivi
git status -sb       # ajoute la branche et son avance ou son retard
git fetch            # interroge GitHub sans modifier tes fichiers
git check-ignore -v chemin   # dit quelle règle ignore ce fichier
```

| Message | Sens | Action |
| :--- | :--- | :--- |
| `ahead 1` / `devant 1` | 1 commit local non envoyé | `git push` |
| `behind 1` / `derrière 1` | 1 commit sur GitHub non reçu | `git pull --ff-only` |
| `Fast-forward` | mise à jour sans conflit | rien |
| `pull` refusé | les deux côtés ont avancé, ou un fichier gêne | ne rien forcer, lire le message |

---

## 15. Revenir en arrière

```bash
git restore --staged fichier   # retire du staging, garde les modifications
git restore fichier            # ATTENTION : efface les modifications non commitées
git revert <hash>              # annule un commit par un nouveau commit
```

**Jamais `git push --force`** sur ce projet.

Un secret publié reste dans l'historique : il faut le **révoquer**, le supprimer du fichier ne suffit pas.

---

## 16. Les deux PC ne montrent pas la même chose : que faire ?

Cas vécu (18/12/2026) : le PC du travail était sur la branche `train/ai-env`, 2 commits devant `main`, alors que PC1 était sur `main`. Aucun travail perdu : les deux côtés étaient sur GitHub, mais l'un ne l'avait pas encore reçu.

| Étape | Commande | Ce qu'elle montre |
| :--- | :--- | :--- |
| 1. Sur quelle branche suis-je ? | `git branch --show-current` | la branche active |
| 2. Interroger GitHub (ne modifie rien) | `git fetch` | met à jour la connaissance des branches distantes |
| 3. Voir l'écart | `git log --oneline main..origin/autre-branche` | les commits que `main` n'a pas |
| 4. Comparer les fichiers | `git diff main origin/autre-branche --stat` | les fichiers concernés |
| 5. Décider | voir ci-dessous | |

**Aligner `main` sur l'autre branche, sans conflit.** C'est possible quand `main` n'a rien de plus (avance simple, *fast-forward*) :

```bash
git status --short                         # doit être vide
git fetch
git merge --ff-only origin/autre-branche   # refuse s'il y aurait un conflit
git push origin main                       # STOP : « go push » avant
```

Puis sur l'autre PC :

```bash
git status --short                         # doit être vide
git checkout main
git pull --ff-only
```

Si `--ff-only` refuse, **ne rien forcer** : les deux branches ont chacune des commits propres, il faut lire le message et décider.

---

## 17. Branches : règle simple

* **Une seule branche de travail par dépôt**, la même sur les 2 PC (voir section 13).
* **Une branche à part** seulement pour une expérience risquée (l'entraînement, par exemple). Quand elle est finie : fusion dans `main`, puis les deux PC reviennent sur `main`.
* Une branche déjà fusionnée peut rester sur GitHub sans gêner. Ne rien supprimer sans y avoir réfléchi.
* **Avant de commencer à travailler** : `branch --show-current`. Le piège : croire être sur `main` alors qu'on est ailleurs.

---

## 18. Identité Git : la même sur les 2 PC

Chaque PC a son propre `~/.gitconfig`. Les commits du 08/12 (PC1) et du 16/12 (travail) portaient donc deux adresses e-mail différentes. Ce n'est pas bloquant, mais l'historique devient incohérent.

```bash
git config --global user.name
git config --global user.email    # à comparer entre les 2 PC
```

Pour aligner : section 1. L'adresse choisie est publique dans l'historique d'un dépôt public.

---

## 19. Aide-mémoire : avant de partir / en arrivant

| En arrivant | En partant |
| :--- | :--- |
| `git -C ~/RiemannAi_Lab pull --ff-only` | `git -C ~/RiemannAi_Lab status -sb` |
| `git -C ~/ai-engineering-from-scratch pull --ff-only` | `git -C ~/ai-engineering-from-scratch status -sb` |
| Si `requirements.txt` a changé : `uv pip install --python .venv/bin/python -r requirements.txt` | Si des fichiers restent : `git add` (fichiers nommés), `commit`, `push` |

Lecture de `status -sb` : `## main...origin/main` seul = tout est synchronisé ; `ahead` / `devant` = à envoyer ; `behind` / `derrière` = à récupérer ; une ligne `M` ou `??` = fichier non enregistré.

---

*Mis à jour le 18/12/2026 — 332 lignes.*
