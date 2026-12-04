# PreToolUse for Bash: keeps confidential drafts out of Git and blocks destructive commands.
$data = [Console]::In.ReadToEnd() | ConvertFrom-Json
$cmd = [string]$data.tool_input.command

$rules = @(
    @{ re = 'git\s+(add|commit|stash)\b.*release-drafts'; msg = 'release-drafts/ is confidential and never goes into Git.' },
    @{ re = 'git\s+add\s+(-A|--all|\.)(\s|$)'; msg = 'Stage files explicitly by path, so release-drafts/ or data/ cannot slip in.' },
    @{ re = 'git\s+(push|tag|rebase|reset\s+--hard|clean\s+-[a-z]*f)'; msg = 'push, tag, rebase, reset --hard and clean are done by the human.' },
    @{ re = '(rm|Remove-Item)\s.*(data|openchat-backup|\.git)(/|\\|\s|$)'; msg = 'Deleting data, backups or .git is not allowed.' }
)
foreach ($r in $rules) {
    if ($cmd -match $r.re) {
        [Console]::Error.WriteLine("Blocked: $($r.msg)")
        exit 2
    }
}
exit 0
