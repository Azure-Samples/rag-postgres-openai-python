# Decisions

- Source of truth: Git first, then Azure deployment state, then VS Code local state.
- The project and chat/session domains are independent.
- Terminal processes are not preserved unless a multiplexed session or supervised process is used.
- No secrets or authentication tokens are stored in project continuity files.
- No Azure mutation or deployment rerun is authorized until the previous deployment state is established.
- The official template was restored by a shallow clone without modifying the remote.
- The PostgreSQL failure is not being treated as a successful or recoverable deployment.
