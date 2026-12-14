# Repository Audit Report

Date: 2026-12-14

## Scope

The audit covered Git state, repository structure, Python and frontend configuration, Azure Bicep, CI workflows, tests, dependency advisories, and local environment compatibility.

## Git relationship

- Branch: `main`
- Remote: `origin` → `https://github.com/Azure-Samples/rag-postgres-openai-python.git`
- Current HEAD: `83d9c87601eb9bcfa82c24d96a431a178549df5e`
- Current working tree: modified; `AUDIT_REPORT.md` has an uncommitted local edit.
- Local commits ahead of upstream: 5
- Local commits:
  - `83d9c87` — Use safe access for AI deployment properties
  - `52d1532` — Fix repository CI, dependencies, and Bicep warnings
  - `dd441ff` — Add repository audit report
  - `48bb970` — Document RAG template research findings
  - `d67beaa` — Add session persistence and recovery runbook
- The local clone is shallow, so older repository history is not fully available.
- No push or fork-branch operation was performed.

## Audit freshness

The validation results and findings below are the original audit snapshot, recorded before commits `52d1532` and `83d9c87`. Those commits subsequently changed CI/dependency/Bicep configuration and AI deployment property access. Their current behavior has not been revalidated as part of the workspace reconciliation, so treat the results below as historical until the relevant checks are rerun.

## Validation results

| Area | Result | Evidence |
|---|---|---|
| Python lint | PASS | `ruff check .` passed |
| Python formatting | PASS | 58 files already formatted |
| Frontend build | PASS | TypeScript and Vite build succeeded |
| Bicep compilation | PASS | `infra/main.bicep` compiled successfully |
| Unit tests | PARTIAL | PostgreSQL-dependent tests failed because localhost PostgreSQL is absent |
| npm production audit | FAIL | 9 production advisories |
| Static type check | LOCAL ENVIRONMENT ISSUE | `ty` could not resolve installed local dependencies in this shell |

The frontend build produced a bundle-size warning and generated ignored static assets under `src/backend/static/`.

The targeted PostgreSQL search suite reported `7 passed, 4 failed`; all 4 failures were `ConnectionRefusedError` on `127.0.0.1:5432`.

## Repository findings

### High priority

1. `package.json` dependency advisories:
   - DOMPurify
   - React Router
   - Picomatch
   - PrismJS
   - Rollup
   - The audit reports 9 production advisories: 6 high and 3 moderate.

2. `.github/dependabot.yaml` points npm updates to `/app/frontend`, but the actual directory is `/src/frontend`. This disables or misroutes automated npm update coverage.

3. `CONTRIBUTING.md` also uses the outdated `/app/frontend` path in its build example. The correct repository path is `/src/frontend`.

4. `.github/workflows/bicep-security-scan.yaml` uploads SARIF only to a hard-coded repository name for `azure-search-openai-demo`, not this repository. Security alerts may therefore not be uploaded for this project.

### Medium priority

5. Bicep compilation passes but reports nullable-resource access, unused parameter, and unnecessary `dependsOn` warnings. These should be resolved before tightening CI to fail on warnings.

6. The test workflow provisions PostgreSQL only on CI runners and does not provide an equivalent simple local setup outside the dev container. Local tests currently require PostgreSQL plus pgvector.

7. The Node engine in `src/frontend/package.json` remains `>=14`, while the CI workflow uses Node 18 and the repository uses Vite 6. Updating the stated minimum Node version should be part of a documented upgrade.

8. The macOS CI setup uses PostgreSQL 18 and Linux uses PostgreSQL 16, while the deployment template provisions PostgreSQL 15. This is reasonable for cross-version coverage but is not a direct parity test for Azure deployment behavior.

### Lower priority

9. The frontend bundle has a `>500 kB` chunk warning. It is not a build failure, but code splitting or chunk configuration should be reviewed.

10. `infra/core/host/container-registry.bicep` contains one infrastructure diagnostic TODO.

## Upgrade order

1. Restore the dev/test database locally or in a disposable container.
2. Fix Dependabot and CONTRIBUTING frontend paths.
3. Remediate npm advisories, using a staged upgrade rather than `npm audit fix --force`.
4. Run frontend, Python, Playwright, and PostgreSQL tests after each dependency group upgrade.
5. Upgrade React/Router and React Syntax Highlighter only together because the audit suggests breaking changes.
6. Correct or retest Bicep nullable access warnings.
7. Recreate a valid azd environment and resolve PostgreSQL deployment capability before rerunning `azd up`.

## Azure deployment finding

The target `vscode-dev-b64da6-rg` PostgreSQL deployment failed with `ParameterOutOfRange`; Azure OpenAI and the Container Apps/Azure Monitor resources were already deployed successfully. No cloud mutation or deployment rerun was performed during this audit.

## Previous alpha_llm Azure work

Two Azure AI resources with matching names were found:

- `alpha-llm`
  - Resource group: `rg-nguyencuong.2509-1736`
  - Location: East Asia
  - Kind: `AIServices`
  - Endpoint: `https://alpha-llm.cognitiveservices.azure.com/`
  - Foundry project: `alpha-llm/alpha-llm`
  - No model deployment is currently listed.

- `alpha-llm-resource`
  - Resource group: `sowhat19879`
  - Location: East US
  - Kind: `AIServices`
  - Endpoint: `https://alpha-llm-resource.cognitiveservices.azure.com/`
  - Foundry project: `alpha-llm-resource/alpha-llm`
  - Deployments:
    - `Phi-4`, model version 2, `GlobalStandard`, capacity 19
    - `gpt-5.4`, version `2026-03-05`, `GlobalStandard`, capacity 100
    - `text-embedding-3-large`, version 1, `GlobalStandard`, capacity 30

No Azure Container App was found for the identified alpha resources. No keys or credentials were read or stored.

## Recommended next workspace task

Create a dedicated PostgreSQL test container and add the exact frontend and dependency remediation as a separate reviewable Git branch.

