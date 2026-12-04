# PreToolUse: published migrations are immutable (ADR 0001), secrets and runtime data stay untouched.
$data = [Console]::In.ReadToEnd() | ConvertFrom-Json
$path = $data.tool_input.file_path
if (-not $path) { exit 0 }
$norm = $path -replace '\\', '/'

if ($norm -match '/internal/store/migrations/[^/]+\.sql$' -and (Test-Path $path)) {
    [Console]::Error.WriteLine("Blocked: existing migration $path must not change. Create a new file with the next number instead (ADR 0001).")
    exit 2
}
if ($norm -match '(^|/)(\.env(\.(?!example$)[^/]+)?|data/[^/]+|openchat-backup/.*)$') {
    [Console]::Error.WriteLine("Blocked: $path holds secrets or runtime data.")
    exit 2
}
exit 0
