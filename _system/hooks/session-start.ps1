# SessionStart hook: adds the last session card and the open topics to Claude's context.
# Output: hookSpecificOutput.additionalContext as UTF-8 JSON without BOM. Reads files and prints; writes nothing.
# ASCII only, PowerShell 5.1 compatible. A missing file drops its section; nothing to say prints nothing; never fails.
$ErrorActionPreference = 'SilentlyContinue'
try {
    $utf8 = New-Object System.Text.UTF8Encoding $false
    [Console]::OutputEncoding = $utf8
    $limit = 4000
    $ell = [string][char]0x2026

    # Vault: two folders above this script; else the project dir Claude Code passes.
    $vault = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
    if (-not (Test-Path (Join-Path $vault '70-Memory')) -and $env:CLAUDE_PROJECT_DIR) { $vault = $env:CLAUDE_PROJECT_DIR }

    $session = '????????'
    if ([Console]::IsInputRedirected) {
        [Console]::InputEncoding = $utf8
        try { $in = [Console]::In.ReadToEnd() | ConvertFrom-Json; if ($in.session_id) { $session = $in.session_id.Substring(0, 8) } } catch { }
    }

    function Get-Body([string]$path) {
        if (-not (Test-Path -LiteralPath $path)) { return '' }
        $text = [IO.File]::ReadAllText($path, $utf8)
        return ($text -replace '(?s)\A---\r?\n.*?\r?\n---[ \t]*\r?\n', '')
    }

    # Last session: newest card's heading with its Open/Next/Decided bullets (whole card if none); second card's heading only.
    $cards = @()
    $current = $null
    foreach ($line in ((Get-Body (Join-Path $vault '70-Memory\Last-Session.md')) -split "\r?\n")) {
        if ($line -like '## *') {
            if ($current) { $cards += $current }
            $current = $line
        } elseif ($current) {
            $current += "`n" + $line
        }
    }
    if ($current) { $cards += $current }
    $last = ''
    if ($cards.Count -gt 0) {
        $lines = @($cards[0] -split "`n")
        $picked = @($lines | Select-Object -Skip 1 | Where-Object { $_ -match '^- (Open|Next|Decided)' })
        $first = if ($picked.Count -gt 0) { (@($lines[0]) + $picked) -join "`n" } else { $lines -join "`n" }
        $second = if ($cards.Count -gt 1) { ($cards[1] -split "`n")[0] } else { '' }
        $last = ((@($first, $second) | Where-Object { $_ }) -join "`n").Trim()
    }

    # Open topics: lines starting with "- [", each cut at 160 chars on a word boundary.
    $topics = @()
    foreach ($s in ((Get-Body (Join-Path $vault '70-Memory\Topics.md')) -split "\r?\n" | Where-Object { $_ -like '- `[*' })) {
        if ($s.Length -gt 160) {
            $cut = $s.Substring(0, 160)
            $sp = $cut.LastIndexOf(' ')
            if ($sp -gt 0) { $cut = $cut.Substring(0, $sp) }
            $s = $cut.TrimEnd() + $ell
        }
        $topics += $s
    }

    if (-not $last -and $topics.Count -eq 0) { exit 0 }
    $parts = @("Session start (added by the start hook)", "Started: $(Get-Date -Format 'yyyy-MM-dd HH:mm')", "Session id (for the Last-Session card): $session")
    if ($last) { $parts += "`n### Last session`n$last" }
    if ($topics.Count -gt 0) { $parts += "`n### Open topics`n" + ($topics -join "`n") }
    $context = $parts -join "`n"
    if ($context.Length -gt $limit) {
        $context = $context.Substring(0, $limit) + "`n[cut: open 70-Memory/Last-Session.md and Topics.md]"
    }
    $json = @{ hookSpecificOutput = @{ hookEventName = 'SessionStart'; additionalContext = $context } } | ConvertTo-Json -Compress -Depth 4
    [Console]::Out.Write($json)
} catch { }
exit 0
