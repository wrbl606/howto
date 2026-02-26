/// Help text for -h/--help.
String get helpText =>
    '''
howto - Generate Unix commands from natural language using MistralAI.

USAGE
  howto [options] [prompt]
  echo "prompt" | howto [options]

DESCRIPTION
  Sends your prompt to MistralAI with your shell and OS context, then shows
  command suggestions in an interactive list. Use arrow keys to move, press
  "y" to accept a command. The chosen command is printed to stdout so you can
  run it as-is or edit it first.

OPTIONS
  -t, --token <token>   Mistral API token (default: \$HOWTO_TOKEN)
  -m, --model <model>  Model name (default: \$HOWTO_MODEL or $defaultModel)
  -b, --base-url <url> API base URL, e.g. http://localhost:11434/v1 for Ollama (default: \$HOWTO_BASE_URL)
  -h, --help            Show this help and exit.

EXAMPLES
  howto list recent log files
  howto find large files in the current directory
  echo "count lines in all dart files" | howto
  howto -b http://localhost:11434/v1 -m llama2 list log files   # use local Ollama

ENVIRONMENT
  HOWTO_TOKEN   Mistral API token (used if -t is not set).
  HOWTO_MODEL   Model name (used if -m is not set).
  HOWTO_BASE_URL  API base URL (used if -b is not set). Set for Ollama, e.g. http://localhost:11434/v1
''';

const String defaultModel = 'codestral-latest';
