# Automatisation de l'environnement de travail Tmux (`projetai`)

Ce document regroupe l'ensemble des scripts et fonctions shell créés pour automatiser l'édition et l'exécution des exercices multi-langages (**Python**, **TypeScript**, **Rust**) sous WSL.

---

## 1. Script d'édition : `~/bin/start_devai.sh`

Ouvre une session `tmux` nommée `COURSAI_<dossier>` avec une fenêtre `EXOAI` divisée en **3 panneaux horizontaux** (`nano`) pour éditer automatiquement les fichiers `.py`, `.ts` et `.rs` du dossier ciblé.

```bash
#!/bin/bash

# Dossier cible (par défaut 01-dev-env si aucun argument n'est donné)
EXO="\${1:-01-dev-env}"
SESSION="COURSAI_\${EXO}"
DIR="HOME/projetai/myexos/EXO"

if [ ! -d "\$DIR" ]; then
    echo "Erreur : Le dossier \$DIR n'existe pas."
    exit 1
fi

# Recherche automatique du premier fichier pour chaque langage (sinon nom par défaut)
FILE_PY=(find "DIR" -maxdepth 1 -name "*.py" | head -n 1)
FILE_PY="\({FILE_PY:-\)DIR/exo.py}"

FILE_TS=(find "DIR" -maxdepth 1 -name "*.ts" | head -n 1)
FILE_TS="\({FILE_TS:-\)DIR/exo.ts}"

FILE_RS=(find "DIR" -maxdepth 1 -name "*.rs" | head -n 1)
FILE_RS="\({FILE_RS:-\)DIR/exo.rs}"

tmux has-session -t "\$SESSION" 2>/dev/null

if [ \$? != 0 ]; then
    # Panneau 0 : Python
    tmux new-session -d -s "SESSION" -n "EXOAI" -c "DIR"
    tmux select-pane -t "\$SESSION":EXOAI.0 -T "(basename "FILE_PY")"
    tmux send-keys -t "\(SESSION":EXOAI.0 "nano \"\)FILE_PY\"" C-m

    # Panneau 1 : TypeScript
    tmux split-window -v -t "SESSION":EXOAI -c "DIR"
    tmux select-pane -t "\$SESSION":EXOAI.1 -T "(basename "FILE_TS")"
    tmux send-keys -t "\(SESSION":EXOAI.1 "nano \"\)FILE_TS\"" C-m

    # Panneau 2 : Rust
    tmux split-window -v -t "SESSION":EXOAI -c "DIR"
    tmux select-pane -t "\$SESSION":EXOAI.2 -T "(basename "FILE_RS")"
    tmux send-keys -t "\(SESSION":EXOAI.2 "nano \"\)FILE_RS\"" C-m

    # Mise en page et focus
    tmux select-layout -t "\$SESSION":EXOAI even-vertical
    tmux select-pane -t "\$SESSION":EXOAI.0
fi

tmux select-window -t "\$SESSION":EXOAI
tmux attach-session -t "\$SESSION"
```

---

## 2. Script d'exécution : `~/bin/start_execai.sh`

Ouvre une session `tmux` nommée `TESTAI_<dossier>` avec une fenêtre `EXECAI` divisée en **3 colonnes verticales** (`runrs`, `runpy`, `runts`) et active automatiquement l'environnement virtuel Python avec `ipython`.

```bash
#!/bin/bash

# Dossier cible (par défaut 01-dev-env si aucun argument n'est donné)
EXO="\${1:-01-dev-env}"
SESSION="TESTAI_\${EXO}"
DIR="HOME/projetai/myexos/EXO"

# Vérifier que le dossier existe
if [ ! -d "\$DIR" ]; then
    echo "Erreur : Le dossier \$DIR n'existe pas."
    exit 1
fi

tmux has-session -t "\$SESSION" 2>/dev/null

if [ \$? != 0 ]; then
    # Panneau 0 : Rust (runrs)
    tmux new-session -d -s "SESSION" -n "EXECAI" -c "DIR"
    tmux select-pane -t "\$SESSION":EXECAI.0 -T "runrs"

    # Panneau 1 : Python / IPython (runpy)
    tmux split-window -h -t "SESSION":EXECAI -c "DIR"
    tmux select-pane -t "\$SESSION":EXECAI.1 -T "runpy"
    tmux send-keys -t "\$SESSION":EXECAI.1 "source ~/.venv/bin/activate && ipython" C-m

    # Panneau 2 : TypeScript (runts)
    tmux split-window -h -t "SESSION":EXECAI -c "DIR"
    tmux select-pane -t "\$SESSION":EXECAI.2 -T "runts"

    # Égaliser la largeur des 3 colonnes et se placer sur le premier
    tmux select-layout -t "\$SESSION":EXECAI even-horizontal
    tmux select-pane -t "\$SESSION":EXECAI.0
fi

# Forcer l'affichage de la fenêtre EXECAI et attacher
tmux select-window -t "\$SESSION":EXECAI
tmux attach-session -t "\$SESSION"
```

---

## 3. Configuration dans `~/.bashrc`

À placer à la fin du fichier `~/.bashrc` (puis recharger avec `source ~/.bashrc`) :

```bash
# !! Alias et fonctions projet AI !!
alias zeta='source ~/.venv/bin/activate'
alias zetadevai='~/bin/start_devai.sh'
alias zetaexecai='~/bin/start_execai.sh'

zetalist() {
    echo "=== Dossiers d'exercices (~/projetai/myexos) ==="
    ls -1 ~/projetai/myexos 2>/dev/null || echo "Dossier introuvable."
    echo ""
    echo "=== Sessions tmux actives ==="
    tmux ls 2>/dev/null || echo "Aucune session active."
}

zetakill() {
    if [ "\$1" == "all" ]; then
        tmux kill-server 2>/dev/null && echo "Toutes les sessions tmux ont été fermées." || echo "Aucune session active."
    else
        EXO="\${1:-01-dev-env}"
        tmux kill-session -t "COURSAI_\${EXO}" 2>/dev/null && echo "Session COURSAI_\${EXO} fermée."
        tmux kill-session -t "TESTAI_\${EXO}" 2>/dev/null && echo "Session TESTAI_\${EXO} fermée."
    fi
}
```

---

## 4. Installation (en cas de réinstallation)

```bash
mkdir -p ~/bin
chmod +x ~/bin/start_devai.sh ~/bin/start_execai.sh
source ~/.bashrc
```

---

## 5. Commandes et raccourcis rapides

| Commande | Action |
| :--- | :--- |
| `zetadevai` | Ouvre l'éditeur sur le dossier par défaut (`01-dev-env`) |
| `zetadevai 02-git` | Ouvre l'éditeur sur le dossier `02-git` |
| `zetaexecai 02-git` | Ouvre les consoles d'exécution sur le dossier `02-git` |
| `zetalist` | Liste les dossiers d'exercices et les sessions `tmux` actives |
| `zetakill 02-git` | Ferme les sessions d'édition et d'exécution de `02-git` |
| `zetakill all` | Ferme toutes les sessions `tmux` en mémoire |
| `Ctrl + B` puis `D` | Détache la session `tmux` en cours sans fermer les fichiers |
| `Ctrl + B` puis `Flèches` | Change de panneau dans `tmux` |
