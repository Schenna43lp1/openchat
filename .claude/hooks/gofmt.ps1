# PostToolUse: formats every edited .go file so CI's gofmt check never fails.
$data = [Console]::In.ReadToEnd() | ConvertFrom-Json
$path = $data.tool_input.file_path
if ($path -and $path.EndsWith('.go') -and (Test-Path $path)) {
    gofmt -w $path 2>&1 | Out-Null
}
exit 0
