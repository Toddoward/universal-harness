#!/bin/bash

echo "🚀 Setting up Universal AI Harness Symlinks... (Linux/Mac)"

# Ensure target directories exist
mkdir -p .ai_docs
mkdir -p .agents
mkdir -p .claude
mkdir -p .claudedoc
mkdir -p .gemini

AGENTS.md

# 0. Copy .env.example to .env
if [ ! -f ".env" ]; then
    cp ".env.example" ".env"
    echo "✅ Copied .env.example to .env"
    echo "If you would like to use those as Environment Variables, Please input API keys to .env and type the script down below."
    echo 'export $(grep -v "^#" .env | xargs)'
fi

# Helper: link each subdir in .ai_harness/ into a target dir individually
link_subdirs() {
    local target_dir="$1"
    local display_name="$2"
    for dir in .ai_harness/*/; do
        [ -d "$dir" ] || continue
        dirname=$(basename "$dir")
        target="$target_dir/$dirname"
        if [ -d "$target" ] && [ ! -L "$target" ]; then
            echo "⚠️  $target is a real directory. Skipping."
        else
            ln -sfn "../../.ai_harness/$dirname" "$target"
            echo "✅ $display_name: Linked $target -> .ai_harness/$dirname"
        fi
    done
}

# 1. OpenAI Codex Setup
ln -sfn .ai_harness/CONSTITUTION.md AGENTS.md
echo "✅ Codex: Linked AGENTS.md -> .ai_harness/CONSTITUTION.md"
link_subdirs ".agents" "Codex"

# 2. Claude Setup
ln -sfn .ai_harness/CONSTITUTION.md CLAUDE.md
echo "✅ Claude: Linked CLAUDE.md -> .ai_harness/CONSTITUTION.md"
link_subdirs ".claude" "Claude"
if [ -d ".claudedoc/" ] && [ ! -L ".claudedoc/" ]; then
    echo "⚠️  .claudedoc/ is a real directory. Skipping."
else
    ln -sfn ../.ai_docs/ .claudedoc/
    echo "✅ Claude: Linked .claudedoc/ -> .ai_docs/"
fi

# 3. Gemini Setup
ln -sfn .ai_harness/CONSTITUTION.md GEMINI.md
echo "✅ Gemini: Linked GEMINI.md -> .ai_harness/CONSTITUTION.md"
link_subdirs ".gemini" "Gemini"

echo "🎉 Universal AI Harness setup complete!"