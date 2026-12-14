# Current Task

## Objective

Prevent avoidable loss of project files, terminal state, workspace context, Azure deployment context, and Copilot task continuity.

## Completed Research

- Reviewed the official template README and source implementation.
- Confirmed the hybrid RRF, pgvector, full-text search, and function-calling architecture.
- Confirmed the Azure resource topology and cost layers.
- Recorded official documentation and deployment findings in `RESEARCH.md`.
- Confirmed Microsoft Learn currently supports PostgreSQL 15, so the observed `ParameterOutOfRange` requires regional/capability investigation rather than assuming version 15 is retired.
- Completed a repository-wide Git, CI, test, build, and dependency audit.
- Added the concise findings in `AUDIT_REPORT.md`.

## Next Exact Action

1. Open the restored project folder directly in VS Code.
2. Review the target PostgreSQL deployment failure before choosing whether to repair infrastructure.
3. Recreate or recover the `vscode-dev-b64da6` azd environment only after preserving the existing deployment evidence.
4. Do not run `azd up` until the local environment and PostgreSQL version compatibility are explicitly reviewed.

## Running Processes

- `rag-persistence-audit` tmux session: active

## Commands Already Run

```bash
az account show --subscription f2e0edbb-313e-4c4c-8bac-94fe13300571
az group list --subscription f2e0edbb-313e-4c4c-8bac-94fe13300571
az deployment group show -g vscode-dev-b64da6-rg -n postgresql --subscription f2e0edbb-313e-4c4c-8bac-94fe13300571
git clone --depth 1 https://github.com/Azure-Samples/rag-postgres-openai-python.git
tmux new-session -d -s rag-persistence-audit
```

