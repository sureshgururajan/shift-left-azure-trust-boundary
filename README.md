# Shift-Left Azure Trust Boundary Enforcement with Orchestration Agents

A working demonstration of shifting Azure organizational trust-boundary validation into pull requests via an Orchestration Agent reviewer, while keeping cloud enforcement deterministic.

## Prerequisites

- **Python**: 3.10+ (3.11 / 3.14 supported)
- **DeepSeek / OpenAI API Key**: `DEEPSEEK_API_KEY` configured in environment or GitHub Secrets.

## Project Structure

- `bicep/`:
  - `compliant-storage.bicep`: Compliant Azure Storage Account (`publicNetworkAccess: 'Disabled'`, `networkAcls.defaultAction: 'Deny'`).
  - `flawed-storage.bicep`: Flawed Azure Storage Account (`publicNetworkAccess: 'Enabled'`, `networkAcls.defaultAction: 'Allow'`).
- `policies/`:
  - `azure_trust_boundary_objective.json`: Security policy objective (preventing public network ingress on production storage).
  - `exception_manifest.json`: Approved vendor exception manifest (e.g., `EXC-AZURE-2026-01`).
- `agent/`:
  - `agent_reviewer.py`: Contextual Orchestration Agent reviewer evaluating Bicep templates against policy objectives and exception manifests.
- `.github/workflows/`:
  - `azure-trust-boundary-review.yml`: GitHub Actions workflow posting/updating PR review comments automatically.
- `run_demo.py`: One-command CLI runner for local agent review.

## Local Execution

Run the local demo runner:

```bash
python run_demo.py bicep/flawed-storage.bicep
```
