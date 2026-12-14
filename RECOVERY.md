# Recovery Runbook

## Reopen the Project

Open the folder:

```bash
/home/cuong/rag-postgres-openai-python/rag-postgres-openai-python
```

Verify source state:

```bash
cd /home/cuong/rag-postgres-openai-python/rag-postgres-openai-python
git status
git remote -v
```

## Reconnect to the Terminal Session

```bash
tmux attach-session -t rag-persistence-audit
```

List sessions from a separate shell:

```bash
tmux list-sessions
```

The persistent session log is at:

```text
.session-tmux-rag-persistence-audit.log
```

## Inspect Azure State

Read-only:

```bash
az account show
az group show -n vscode-dev-b64da6-rg
az deployment group list -g vscode-dev-b64da6-rg
az deployment group show -g vscode-dev-b64da6-rg -n postgresql
az resource list -g vscode-dev-b64da6-rg -o table
```

Do not run `azd up` or `azd provision` until the failed PostgreSQL deployment and azd environment are understood.

## Resume Copilot Work

Open this project folder, return to the VS Code Chat sessions list, and review `SESSION_STATE.md`, `WORK_LOG.md`, `CURRENT_TASK.md`, and `DECISIONS.md`.

Native Copilot history must be recovered through the VS Code/Copilot sessions UI or Settings Sync if it was synchronized. These files cannot restore chat text.

