# howto

CLI to generate commands from natural language prompt.

Generate Unix commands from natural language using MistralAI (or compatible APIs like Ollama). Sends your prompt with shell and OS context, then shows command suggestions.

## Usage

```text
howto [prompt] [options]
```

Sends your prompt to an LLM with your shell and OS context, then shows the command proposal using bash/zsh unwraping:

```zsh
$(howto "list files bigger than 50MB in the directories two levels deep") [TAB]
```

### Options

| Option | Description |
|--------|-------------|
| `-t`, `--token <token>` | Mistral API token (default: `$HOWTO_TOKEN`) |
| `-m`, `--model <model>` | Model name (default: `$HOWTO_MODEL` or `codestral-latest`) |
| `-b`, `--base-url <url>` | API base URL, e.g. `http://localhost:11434/v1` for Ollama (default: `$HOWTO_BASE_URL`) |
| `-h`, `--help` | Show help and exit |

### Examples

```bash
$(howto list recent log files) [TAB]
$(howto -b http://localhost:11434/v1 -m qwen2.5-coder list log files) [TAB] # use local Ollama
```

### Environment

| Variable | Description |
|----------|-------------|
| `HOWTO_TOKEN` | Mistral API token (used if `-t` is not set) |
| `HOWTO_MODEL` | Model name (used if `-m` is not set) |
| `HOWTO_BASE_URL` | API base URL (used if `-b` is not set). Set for Ollama, e.g. `http://localhost:11434/v1` |

## License

[MIT License](./LICENSE)
