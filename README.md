[🇰🇷 한국어 (Korean)](./README.kr.md) | [🇬🇧 English (English)](./README.md)

# Universal AI Harness

A centralized, cross-compatible AI developer harness designed to unify behavior across multiple Agent CLI tools (Claude Code, Gemini CLI, Codex CLI, etc.). 

This repository implements **Andrej Karpathy's 4 core guidelines** for reducing common LLM coding mistakes, ensuring all your AI assistants operate from a Single Source of Truth (SSOT).

## The Four Core Principles
1. **Think Before Coding**: Surface assumptions and tradeoffs before acting.
2. **Simplicity First**: Write minimum code. Avoid speculative features.
3. **Surgical Changes**: Touch only what you must. No drive-by refactoring.
4. **Goal-Driven Execution**: Define verifiable success criteria and loop until tests pass.

## Directory Architecture

Each AI tool has its own configuration directory (e.g., `.agents`, `.claude`, `.gemini`), but instead of duplicating the same rules in each, this harness uses a core `.ai_harness/` directory. Symbolic links (symlinks) are used to map each tool's configuration to this central source of truth.

```directory
.universal-harness/
├── .ai_harness/                # 🌟 Core directory shared by all AI agents
│   └── CONSTITUTION.md         # Common principles (Guidelines)
├── .ai_docs/                   # Documentation for AI context
├── EXAMPLES.md                 # English Reference document for anti-patterns
├── EXAMPLES.kr.md              # Korean Reference document for anti-patterns
├── README.md                   # English documentation
├── README.kr.md                # Korean documentation
├── setup_links.sh              # Setup script for Linux/Mac (Bash)
└── setup_links.ps1             # Setup script for Windows (PowerShell)
```

## Installation & Setup
**For Linux / macOS 🐧🍎**
1. Open your terminal or IDE in the project root.
2. Grant execution permission and run the script:

```bash
chmod +x setup_links.sh
./setup_links.sh
```

3. (Optional) Set your API keys to `.env`, then register them as environment variables using the command below.

```bash
export $(grep -v '^#' .env | xargs)
```

**For Windows 🪟**
1. Open PowerShell as **Administrator** (or enable **Developer Mode** in Windows Settings).
    - Windows Settings > System > Advanced - Developer Section
2. Run the script:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process
.\setup_links.ps1
```

3. (Optional) Set your API keys to `.env`, then register them as environment variables using the command below.

```powershell
Get-Content .env | Where-Object { $_ -and -not $_.StartsWith("#") } | ForEach-Object { $name, $value = $_.Split('=', 2); [System.Environment]::SetEnvironmentVariable($name, $value, "Process") }
```

4. Enjoy consistent behavior across your AI agents. 🤗

## Key Features of Symlinks
- Codex: Maps Links `AGENTS.md` to `CONSTITUTION.md` and maps `.agents/`.
- Claude Code: Links `CLAUDE.md` to `CONSTITUTION.md` and maps `.claude/`, `.claudedoc/`.
- Gemini CLI: Links `GEMINI.md` to `CONSTITUTION.md` and maps `.gemini/`.

*Note: To optimize token usage and improve processing speed, the core instruction files read by the AI (inside `.ai_harness/`) are all written in English. It is recommended to write future files in English as well.*