#!/bin/bash

# Dossier cible (par défaut 01-dev-env si aucun argument n'est donné)
EXO="${1:-01-dev-env}"
SESSION="TESTAI_${EXO}"
DIR="$HOME/RiemannAi_Lab/myexos/$EXO"

# Vérifier que le dossier existe
if [ ! -d "$DIR" ]; then
    echo "Erreur : Le dossier $DIR n'existe pas."
    exit 1
fi

tmux has-session -t "$SESSION" 2>/dev/null

if [ $? != 0 ]; then
    # Panneau 0 : Rust (runrs)
    tmux new-session -d -s "$SESSION" -n "EXECAI" -c "$DIR"
    tmux select-pane -t "$SESSION":EXECAI.0 -T "runrs"

    # Panneau 1 : Python / IPython (runpy)
    tmux split-window -h -t "$SESSION":EXECAI -c "$DIR"
    tmux select-pane -t "$SESSION":EXECAI.1 -T "runpy"
    tmux send-keys -t "$SESSION":EXECAI.1 "source ~/RiemannAi_Lab/.venv/bin/activate && ipython" C-m

    # Panneau 2 : TypeScript (runts)
    tmux split-window -h -t "$SESSION":EXECAI -c "$DIR"
    tmux select-pane -t "$SESSION":EXECAI.2 -T "runts"

    # Égaliser la largeur des 3 colonnes et se placer sur le premier
    tmux select-layout -t "$SESSION":EXECAI even-horizontal
    tmux select-pane -t "$SESSION":EXECAI.0
fi

# Forcer l'affichage de la fenêtre EXECAI et attacher
tmux select-window -t "$SESSION":EXECAI
tmux attach-session -t "$SESSION"
