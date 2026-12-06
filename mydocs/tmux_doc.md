# Commandes Tmux

Ce fichier liste les commandes et raccourcis `tmux` usuels.

---

## Ma Liste

### Ouvrir tmux
```bash
tmux
```

### Nommer une session
* **Raccourci :** `Ctrl + b` puis `$`
* **Commande :**
```bash
tmux rename-session -t AncienNom NouveauNom
```

### Nommer une fenêtre (window)
* **Raccourci :** `Ctrl + b` puis `,`
* **Commande :**
```bash
tmux rename-window -t AncienNom NouveauNom
```

### Diviser les panneaux
* **Diviser verticalement (côte à côte) :** `Ctrl + b` puis `%`
* **Diviser horizontalement (l'un sur l'autre) :** `Ctrl + b` puis `"`
* **Diviser en 3 colonnes égales :**
```bash
tmux select-layout even-horizontal
```

### Se déplacer et organiser les panneaux
* **Se déplacer dans les panneaux :** `Ctrl + b` + `Flèches (Haut / Bas / Gauche / Droite)`
* **Pivoter la position des panneaux :** `Ctrl + b` + `Espace` (autant de fois que nécessaire)
* **Zoomer / dézoomer un panneau :** `Ctrl + b` puis `z`
* **Quitter le panneau en cours :** `Ctrl + b` puis `x`, confirmer avec `y`

### Afficher le numéro ou le nombre d'éléments
* **Afficher les numéros sur chaque panneau :** `Ctrl + b` puis `q`
* **Lister en ligne de commande :**
```bash
tmux list-panes      # Nombre et taille des panneaux
tmux list-windows    # Nombre de fenêtres
tmux list-sessions   # Nombre de sessions
```

### Nommer les panneaux
* **Nommer le panneau actif (ex. panneau 1) :**
```bash
tmux select-pane -T "Test md"
```
* **Nommer un panneau à distance (ex. panneau 0 depuis le panneau 1) :**
```bash
tmux select-pane -t 0 -T "doc md"
```

---

## Retailler un panneau

1. **Avant — vérifier les tailles avec `tmux list-panes` :**
   ```text
   0: [60x28] [history 3/2000, 3865 bytes] %15 (active)
   1: [59x28] [history 0/2000, 1415 bytes] %16
   ```
2. **Redéfinir la largeur du panneau 1 depuis le panneau 0 :**
   ```bash
   tmux resize-pane -t 1 -x 21
   ```
3. **Après — vérifier avec `tmux list-panes` :**
   ```text
   0: [98x28] [history 2/2000, 5020 bytes] %15 (active)
   1: [21x28] [history 4/2000, 2120 bytes] %16
   ```

---

## Personnaliser tmux (`~/.tmux.conf`)

Créer ou éditer le fichier de configuration dans son dossier personnel :
```bash
nano ~/.tmux.conf
```

Contenu de configuration :
```tmux
# --- SOURIS & CONFORT ---
# Activer la souris (cliquer, redimensionner, défiler)
#set -g mouse on

# --- RACCOURCIS PERSONNALISÉS ---
# Renommer le panneau actif avec Ctrl + b puis Maj + T
bind T command-prompt -p "Nom du panneau :" "select-pane -T '%%'"
```
