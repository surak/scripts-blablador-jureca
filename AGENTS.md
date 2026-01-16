# AGENTS.md
# Scope: repository root
# Purpose: guidance for agentic coding assistants

## Repository overview
- This repo is a small collection of shell scripts (`*.sh`) and Unicore job specs (`*.u`).
- Scripts submit Unicore jobs, connect to JURECA nodes, and launch Synapse clients.
- There is no build system or application runtime in this repo.

## Build / Lint / Test commands
- There are no build steps defined for this repo.
- There are no lint or test suites defined for this repo.
- The scripts are intended to be run manually from the shell.

### Optional validation (manual)
- Shell syntax check (single file): `bash -n run-gpt-unicore.sh`
- Shell syntax check (all scripts): `bash -n run-*.sh`
- Dry-run of Unicore job submission is not defined here.

### Single-test equivalents
- Not applicable: no test framework or test runner exists in this repo.

## Execution notes (manual)
- Typical usage: `./run-gpt-unicore.sh` (or another `run-*.sh` script).
- These scripts assume:
  - `screen` is installed and available.
  - `ucc` (Unicore command-line) is installed and configured.
  - `~/synapse/bin/client` exists and is executable.
  - Network access to JURECA and the WS endpoint is available.

## Code style guidelines

### Shell scripts (`*.sh`)
- Use `#!/bin/bash` as the shebang (matching current scripts).
- Keep scripts POSIX-friendly when possible, but bash is acceptable.
- Prefer explicit variables for session names, ports, and job names.
- Keep side effects obvious: echo before long-running steps.
- Use consistent quoting:
  - Double-quote variables unless globbing is intended.
  - Quote string arguments passed to `pgrep`/`pkill`.
- Avoid one-letter variable names.
- Keep indentation to 4 spaces inside `if` blocks.
- Use `if pgrep ...; then ...; fi` instead of `test` for process checks.
- When killing processes, log intent before `pkill`.
- If commands may fail, consider short-circuiting with `set -e` or
  explicit error checks, but keep behavior consistent with existing scripts.

### Unicore job specs (`*.u`)
- Keep JSON structure as is with double quotes.
- Use 2-space indentation (matching current files).
- Keep keys ordered similarly for readability: Executable, Site, Project,
  Group, Resources.
- Keep Resource fields as strings (e.g., `"Nodes": "1"`).

## Imports and dependencies
- Not applicable: there is no compiled language or import system here.
- External dependencies are CLI tools (`screen`, `ucc`, `ssh`, `synapse`).

## Formatting
- Keep lines under ~100 characters when feasible.
- Prefer blank lines between logical blocks (submit job, wait, connect, client).
- Avoid trailing whitespace.

## Naming conventions
- Script names: `run-<model>-unicore.sh` or `run-<model>-on-jureca.u`.
- Variable names: uppercase with underscores for constants (`SESSION_NAME`).
- Use descriptive names (e.g., `JOB_NODE`, `JOB_NAME`).

## Error handling
- Scripts currently assume success for `ucc` and `screen` commands.
- When adding new logic, log failures clearly and fail fast if possible.
- Avoid silent failures; prefer `echo` with a clear message.

## Process handling
- Always ensure existing Synapse clients are stopped before relaunching.
- Use `pgrep -f` and `pkill -f` with a precise, full command match.
- If multiple clients are expected, be explicit to avoid collateral kills.

## Logging
- Keep `echo` messages short and informative.
- Prefer present tense for actions: “Submitting job...”, “Starting client...”.

## Security and secrets
- Do not add secrets or tokens to scripts.
- If a script needs a token, read it from environment variables.
- Avoid committing private hostnames unless they are already in use.

## File additions
- Avoid adding new scripts unless required by the task.
- Prefer editing existing scripts to maintain consistency.

## Cursor/Copilot rules
- No `.cursor/rules/`, `.cursorrules`, or `.github/copilot-instructions.md`
  were found in this repository. If they are added later, follow them.

## Change checklist (for agents)
- Identify the specific script(s) being modified.
- Keep behavior consistent with other `run-*.sh` scripts.
- Validate the script with `bash -n` if you touch shell syntax.
- Keep changes minimal and focused on the task.

## Communication expectations
- Prefer concise, actionable updates.
- Provide file references with paths and line numbers when relevant.
- Suggest manual validation steps when appropriate.
