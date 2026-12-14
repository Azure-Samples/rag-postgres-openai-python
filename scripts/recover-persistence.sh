#!/usr/bin/env bash
set -euo pipefail

PROJECT="/home/cuong/rag-postgres-openai-python/rag-postgres-openai-python"
SESSION="rag-persistence-audit"
LOG="$PROJECT/.session-tmux-rag-persistence-audit.log"

cd "$PROJECT"

if tmux has-session -t "$SESSION" 2>/dev/null; then
  echo "tmux session '$SESSION' is already running"
else
  tmux new-session -d -s "$SESSION" -c "$PROJECT" 'exec bash'
  tmux pipe-pane -t "$SESSION:0.0" -o "cat >> $LOG"
  echo "created tmux session '$SESSION'"
fi

echo "Reconnect with: tmux attach-session -t $SESSION"
echo "Project state:"
git status --short --branch
