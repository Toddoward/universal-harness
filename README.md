[🇰🇷 한국어 (Korean)](./README.kr.md) | [🇬🇧 English (English)](./README.md)

# Universal AI Harness

A centralized, cross-compatible AI developer harness designed to unify behavior across multiple LLM CLI tools and editors (Cursor, Claude Code, Gemini CLI, Aider, etc.). 

This repository implements **Andrej Karpathy's 4 core guidelines** for reducing common LLM coding mistakes, ensuring all your AI assistants operate from a Single Source of Truth (SSOT).

## The Four Core Principles
1. **Think Before Coding**: Surface assumptions and tradeoffs before acting.
2. **Simplicity First**: Write minimum code. Avoid speculative features.
3. **Surgical Changes**: Touch only what you must. No drive-by refactoring.
4. **Goal-Driven Execution**: Define verifiable success criteria and loop until tests pass.

## Directory Architecture

Each AI tool has its own configuration directory (e.g., `.cursor`, `.gemini`), but instead of duplicating the same rules in each, this harness uses a core `.ai_harness/` directory. Symbolic links (symlinks) are used to map each tool's configuration to this central source of truth.

```directory
.universal-harness/
├── .ai_harness/                 # 🌟 Core directory shared by all AI agents
│   └── CONSTITUTION.md          # Common principles (Guidelines)
├── EXAMPLES.md                  # Reference document for anti-patterns and solutions
├── README.md                    # English documentation
├── README.kr.md                 # Korean documentation
└── setup_links.sh               # Utility script to generate symlinks automatically
```

## Installation & Setup

1. Copy the `.ai_harness` directory and `setup_links.sh` into your project root.
2. Run `bash setup_links.sh` to generate the necessary symlinks for your favorite AI tools.

```bash
chmod +x setup_links.sh
./setup_links.sh
```

3. (Optional) Set your API keys to `.env`, then register them as environment variables using the command below.

```bash
export $(grep -v '^#' .env | xargs)
```

4. Enjoy consistent behavior across your AI agents. 🤗

### What the script does:

- Cursor: Maps `.cursor/rules/` to `.ai_harness/rules/`
- Claude Code: Symlinks `CLAUDE.md` to `.ai_harness/CONSTITUTION.md`, `.claude/` to `.ai_harness/` and `.claudedoc` to `.ai_docs`.
- Gemini CLI: Symlinks `GEMINI.md` to `.ai_harness/CONSTITUTION.md` and `.gemini/` to `.ai_harness/`

*Note: To optimize token usage and improve processing speed, the core instruction files read by the AI (inside `.ai_harness/` and `EXAMPLES.md`) are all written in English. It is recommended to write future files in English as well.*