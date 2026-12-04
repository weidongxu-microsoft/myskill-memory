$ErrorActionPreference = 'Stop'
[Console]::InputEncoding = New-Object System.Text.UTF8Encoding($false)
[Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)

try {
    $event = [Console]::In.ReadToEnd() | ConvertFrom-Json
    if ($event.stop_hook_active -eq $true) { '{}'; exit 0 }
    $dir = Join-Path $event.cwd '.memory'
    if (-not (Test-Path -LiteralPath $dir -PathType Container)) { '{}'; exit 0 }

    $reason = 'If this request produced a durable, non-sensitive finding, save it locally with the memory skill. Never save secrets or sensitive or personal data. If nothing qualifies, finish without saving. Do not repeat this check.'
    @{ decision = 'block'; reason = $reason } | ConvertTo-Json -Compress
}
catch {
    '{}'
}
