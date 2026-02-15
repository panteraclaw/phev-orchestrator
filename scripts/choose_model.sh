#!/bin/bash
# Model Orchestrator - Intelligent model selection based on task complexity and budget

TASK_TYPE="${1:-simple}"  # simple|medium|complex|creative
FORCE_MODEL="${2:-auto}"   # auto|claude|openai|gemini

CONFIG_FILE="$HOME/.openclaw/model-orchestrator/config.json"
USAGE_LOG="$HOME/.openclaw/model-orchestrator/usage.json"

# Get current month usage (would integrate with Convex DB in production)
get_usage_percentage() {
  local model=$1
  # Placeholder - in real version, query Convex DB
  echo "0.45"  # 45% used
}

# Choose optimal model based on task and budget
choose_optimal_model() {
  local task=$1
  
  case $task in
    simple)
      echo "gemini-2.5-flash"
      ;;
    medium)
      local usage=$(get_usage_percentage "openai")
      if (( $(echo "$usage < 0.7" | bc -l) )); then
        echo "openai-gpt4o"
      else
        echo "gemini-2.5-pro"
      fi
      ;;
    complex)
      local claude_usage=$(get_usage_percentage "claude")
      if (( $(echo "$claude_usage < 0.85" | bc -l) )); then
        echo "claude-sonnet-4.5"
      else
        echo "gemini-2.5-pro"
      fi
      ;;
    creative)
      echo "gemini-2.5-flash"
      ;;
    *)
      echo "gemini-2.5-flash"
      ;;
  esac
}

# Main logic
if [ "$FORCE_MODEL" != "auto" ]; then
  echo "$FORCE_MODEL"
else
  choose_optimal_model "$TASK_TYPE"
fi
