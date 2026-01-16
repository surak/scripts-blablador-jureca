# scripts-blablador-jureca

Shell helpers and Unicore job specs for submitting jobs to JURECA and running
Synapse clients.

## What's here
- `run-*-unicore.sh`: Submit jobs, connect to nodes, and start clients.
- `run-*-on-jureca.u`: Unicore job specs for each model.

## Requirements
- `ucc` (Unicore CLI) installed and configured.
- `screen` installed.
- `~/synapse/bin/client` available and executable.
- Network access to JURECA and the WS endpoint.

## Usage
Run one of the scripts directly:

```
./run-gpt-unicore.sh
```

## Notes
- Scripts assume the environment is correctly configured for Unicore.
- See `AGENTS.md` for development guidelines.
