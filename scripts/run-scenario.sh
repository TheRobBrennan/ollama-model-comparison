#!/bin/bash
# Usage: npm run scenario:<N>:<model>
# e.g.   npm run scenario:01:gpt-oss

MODEL=${1:-gpt-oss}
SCENARIO=${2:-01-express-server}

case $MODEL in
  gpt-oss)
    MODEL_DIR="gpt-oss-20b"
    OLLAMA_MODEL="gpt-oss:20b"
    ;;
  gemma4)
    MODEL_DIR="gemma4-e2b"
    OLLAMA_MODEL="gemma4:e2b"
    ;;
  *)
    echo "❌ Unknown model: '$MODEL'"
    echo "   Valid options: gpt-oss, gemma4"
    exit 1
    ;;
esac

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCENARIO_DIR="$REPO_ROOT/scenarios/$SCENARIO"
OUTPUT_DIR="$SCENARIO_DIR/$MODEL_DIR"
PROMPT_FILE="$SCENARIO_DIR/prompt.md"

if [ ! -d "$SCENARIO_DIR" ]; then
  echo "❌ Scenario not found: scenarios/$SCENARIO"
  exit 1
fi

mkdir -p "$OUTPUT_DIR"

PROMPT=$(grep -A1 "^>" "$PROMPT_FILE" | head -1 | sed 's/^> //')

echo ""
echo "🚀 ollama-model-comparison"
echo "   Scenario : $SCENARIO"
echo "   Model    : $OLLAMA_MODEL"
echo "   Output   : scenarios/$SCENARIO/$MODEL_DIR/"
echo ""
echo "📋 Prompt: $PROMPT"
echo ""
echo "Claude Code will open in the output directory."
echo "Paste or run the prompt above — generated files will land in the right place."
echo ""

cd "$OUTPUT_DIR" && ollama launch claude --model "$OLLAMA_MODEL"
