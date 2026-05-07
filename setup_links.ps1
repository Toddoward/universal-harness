# PowerShell Script: setup_links.ps1

$PSScriptRoot = Get-Location
Write-Host "🚀 Setting up Universal AI Harness Symlinks... (Windows)"

# Ensure target directories exist
$dirs = ".agents", ".claude", ".gemini", ".ai_docs"
foreach ($d in $dirs) {
    if (!(Test-Path "$PSScriptRoot/$d")) {
        New-Item -ItemType Directory -Path "$PSScriptRoot/$d" -Force | Out-Null
    }
}

# 0. Copy .env.example to .env
if (!(Test-Path "$PSScriptRoot/.env")) {
    if (Test-Path "$PSScriptRoot/.env.example") {
        Copy-Item "$PSScriptRoot/.env.example" "$PSScriptRoot/.env"
        Write-Host "✅ Copied .env.example to .env`nIf you want to use those as Environment Variables, Please input API keys to .env and type the script down below."
        Write-Host 'Get-Content .env | Where-Object { $_ -and -not $_.StartsWith("#") } | ForEach-Object { $name, $value = $_.Split(''='', 2); [System.Environment]::SetEnvironmentVariable($name, $value, "Process") }'
    }
}

# Helper: link each subdir in .ai_harness/ into a target dir individually
function link_subdirs($target_dir, $display_name) {
    $harnessPath = Join-Path $PSScriptRoot ".ai_harness"
    if (Test-Path $harnessPath) {
        Get-ChildItem $harnessPath -Directory | ForEach-Object {
            $dirname = $_.Name
            $target = Join-Path $PSScriptRoot "$target_dir/$dirname"
            $source = Join-Path $PSScriptRoot ".ai_harness/$dirname"
            
            if (Test-Path $target) {
                $item = Get-Item $target
                if ($item.Attributes -match "Directory" -and $item.LinkType -ne "SymbolicLink") {
                    Write-Host "⚠️  $target_dir/$dirname is a real directory. Skipping."
                    return
                }
                Remove-Item $target -Force -Recurse -ErrorAction SilentlyContinue
            }
            
            try {
                New-Item -ItemType SymbolicLink -Path $target -Value $source -ErrorAction Stop | Out-Null
                Write-Host "✅ ${display_name}: Linked $target_dir/$dirname -> .ai_harness/$dirname"
            } catch {
                Write-Host "❌ ${display_name} Error: It needs an administrator permission or developer mode.`nPlease Check the Windows Settings > System > Advanced - Developer Section - Developer Mode`nPlease try 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process'"
            }
        }
    }
}

# 1. OpenAI Codex Setup
$agentsTarget = Join-Path $PSScriptRoot "AGENTS.md"
$constitutionSource = Join-Path $PSScriptRoot ".ai_harness/CONSTITUTION.md"
if (Test-Path $agentsTarget) { Remove-Item $agentsTarget -Force }
try {
    New-Item -ItemType SymbolicLink -Path $agentsTarget -Value $constitutionSource -ErrorAction Stop | Out-Null
    Write-Host "✅ Codex: Linked AGENTS.md -> .ai_harness/CONSTITUTION.md"
} catch { Write-Host "❌ Codex Error: It needs an administrator permission." }
link_subdirs ".agents" "Codex"

# 2. Claude Setup
$claudeTarget = Join-Path $PSScriptRoot "CLAUDE.md"
if (Test-Path $claudeTarget) { Remove-Item $claudeTarget -Force }
try {
    New-Item -ItemType SymbolicLink -Path $claudeTarget -Value $constitutionSource -ErrorAction Stop | Out-Null
    Write-Host "✅ Claude: Linked CLAUDE.md -> .ai_harness/CONSTITUTION.md"
} catch { Write-Host "❌ Claude Error: It needs an administrator permission." }
link_subdirs ".claude" "Claude"

$claudedocTarget = Join-Path $PSScriptRoot ".claudedoc"
$docsSource = Join-Path $PSScriptRoot ".ai_docs"
if (Test-Path $claudedocTarget) {
    $item = Get-Item $claudedocTarget
    if ($item.Attributes -match "Directory" -and $item.LinkType -ne "SymbolicLink") {
        Write-Host "⚠️  .claudedoc/ is a real directory. Skipping."
    } else {
        Remove-Item $claudedocTarget -Force
        New-Item -ItemType SymbolicLink -Path $claudedocTarget -Value $docsSource | Out-Null
        Write-Host "✅ Claude: Linked .claudedoc/ -> .ai_docs/"
    }
} else {
    New-Item -ItemType SymbolicLink -Path $claudedocTarget -Value $docsSource | Out-Null
    Write-Host "✅ Claude: Linked .claudedoc/ -> .ai_docs/"
}

# 3. Gemini Setup
$geminiTarget = Join-Path $PSScriptRoot "GEMINI.md"
if (Test-Path $geminiTarget) { Remove-Item $geminiTarget -Force }
try {
    New-Item -ItemType SymbolicLink -Path $geminiTarget -Value $constitutionSource -ErrorAction Stop | Out-Null
    Write-Host "✅ Gemini: Linked GEMINI.md -> .ai_harness/CONSTITUTION.md"
} catch { Write-Host "❌ Gemini Error: It needs an administrator permission." }
link_subdirs ".gemini" "Gemini"

Write-Host "🎉 Universal AI Harness setup complete!"