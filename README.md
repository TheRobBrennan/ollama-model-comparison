# ollama-model-comparison

Side-by-side comparison of locally-hosted Ollama models on identical coding scenarios.

Inspired by: https://faun.pub/i-replaced-codex-with-gemma-4-ollama-heres-my-local-ai-coding-agent-e18307e35d6f

## Models

| Model | Launch command |
|---|---|
| `gpt-oss:20b` | `npm run launch:gpt-oss` |
| `gemma4:e2b` | `npm run launch:gemma4` |

## How to run a scenario

1. `npm run launch:gpt-oss` (or `launch:gemma4`) to start Claude Code with the target model
2. Navigate to `scenarios/<scenario>/`
3. Read `prompt.md` for the scenario prompt
4. Run the prompt and save generated code to the model's subfolder (e.g. `gpt-oss-20b/`)
5. Note observations in `prompt.md`

## Scenarios

| # | Scenario | Prompt |
|---|---|---|
| 01 | Express Server | Explain how a basic Express server works with an example |

## Results

See each `scenarios/<scenario>/prompt.md` for per-model notes and observations.
