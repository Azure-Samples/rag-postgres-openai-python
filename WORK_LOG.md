# Work Log

## 2026-12-14

- 14:32Z: Started forensic discovery.
- 14:32Z: Confirmed Linux host identity, Azure Linux 3.0, Bash, `/home/cuong`, and overlay filesystem.
- 14:32Z: Confirmed tools including Azure CLI 2.91.0, azd 1.37.1, Git 2.45.4, Python 3.12.16, Node 24.22.1, tmux 3.4, and screen 4.09.01.
- 14:32Z: Observed an active `azd init -t ... --up` process at the beginning of discovery; it was no longer present after deployment-state inspection.
- 14:33Z: Located target resource group and deployment operations.
- 14:33Z: Confirmed target PostgreSQL deployment failed with `ParameterOutOfRange`.
- 14:33Z: Discovered VS Code server build 1.150.0 and a native Copilot session-store database.
- 14:34Z: Discovered the project directory had become empty and restored the official template from GitHub.
- 14:34Z: Confirmed the restore is clean and connected to the official Azure Samples remote.
- 14:34Z: Created named tmux session `rag-persistence-audit`.

