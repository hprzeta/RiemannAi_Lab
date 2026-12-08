# Alias IA ZETA (chargé par ~/.bashrc)
ZETAAI_DIR="$HOME/RiemannAi_Lab"

alias zetaai='source "$ZETAAI_DIR/.venv/bin/activate"'
alias zetaaidev='"$ZETAAI_DIR/mybins/start_devai.sh"'
alias zetaaiexec='"$ZETAAI_DIR/mybins/start_execai.sh"'

zetaailist() {
    echo "=== Exercices ($ZETAAI_DIR/myexos) ==="
    ls -1 "$ZETAAI_DIR/myexos" 2>/dev/null || echo "Dossier introuvable."
    echo
    echo "=== Sessions tmux actives ==="
    tmux ls 2>/dev/null || echo "Aucune session active."
}

# Ne ferme que les sessions IA, jamais les autres sessions tmux
zetaaikill() {
    local exo="${1:-01-dev-env}" motif s n=0
    if [ "$exo" = "all" ]; then motif='^(COURSAI|TESTAI)_'; else motif="^(COURSAI|TESTAI)_${exo}\$"; fi
    for s in $(tmux ls -F '#S' 2>/dev/null | grep -E "$motif"); do
        tmux kill-session -t "=$s" && echo "Session $s fermée." && n=$((n+1))
    done
    [ "$n" -gt 0 ] || echo "Aucune session IA à fermer."
}
