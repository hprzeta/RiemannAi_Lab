#!/bin/bash

# Dossier cible (par défaut 01-dev-env si aucun argument n'est donné)
EXO="${1:-01-dev-env}"
SESSION="COURSAI_${EXO}"
DIR="$HOME/RiemannAi_Lab/myexos/$EXO"

if [ ! -d "$DIR" ]; then
    echo "Erreur : Le dossier $DIR n'existe pas."
    exit 1
fi

# Recherche automatique du premier fichier pour chaque langage (sinon nom par défaut)
FILE_PY=$(find "$DIR" -maxdepth 1 -name "*.py" | head -n 1)
FILE_PY="${FILE_PY:-$DIR/exo.py}"

FILE_TS=$(find "$DIR" -maxdepth 1 -name "*.ts" | head -n 1)
FILE_TS="${FILE_TS:-$DIR/exo.ts}"

FILE_RS=$(find "$DIR" -maxdepth 1 -name "*.rs" | head -n 1)
FILE_RS="${FILE_RS:-$DIR/exo.rs}"

tmux has-session -t "$SESSION" 2>/dev/null

if [ $? != 0 ]; then
    # Panneau 0 : Python
    tmux new-session -d -s "$SESSION" -n "EXOAI" -c "$DIR"
    tmux select-pane -t "$SESSION":EXOAI.0 -T "$(basename "$FILE_PY")"
    tmux send-keys -t "$SESSION":EXOAI.0 "nano \"$FILE_PY\"" C-m

    # Panneau 1 : TypeScript
    tmux split-window -v -t "$SESSION":EXOAI -c "$DIR"
    tmux select-pane -t "$SESSION":EXOAI.1 -T "$(basename "$FILE_TS")"
    tmux send-keys -t "$SESSION":EXOAI.1 "nano \"$FILE_TS\"" C-m

    # Panneau 2 : Rust
    tmux split-window -v -t "$SESSION":EXOAI -c "$DIR"
    tmux select-pane -t "$SESSION":EXOAI.2 -T "$(basename "$FILE_RS")"
    tmux send-keys -t "$SESSION":EXOAI.2 "nano \"$FILE_RS\"" C-m

    # Mise en page et focus
    tmux select-layout -t "$SESSION":EXOAI even-vertical
    tmux select-pane -t "$SESSION":EXOAI.0
fi

tmux select-window -t "$SESSION":EXOAI
tmux attach-session -t "$SESSION"
















