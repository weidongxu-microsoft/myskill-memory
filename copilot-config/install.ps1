[CmdletBinding(SupportsShouldProcess)]
param(
    [string] $CopilotHome = (Join-Path $HOME '.copilot'),
    [switch] $Replace
)

$ErrorActionPreference = 'Stop'
$fileName = 'copilot-instructions.md'
$source = Join-Path (Join-Path $PSScriptRoot 'source') $fileName
$target = Join-Path $CopilotHome $fileName
$exists = Test-Path -LiteralPath $target

if ($exists) {
    if (-not (Test-Path -LiteralPath $target -PathType Leaf)) {
        throw "Expected a file at '$target'."
    }
    if ((Get-FileHash -LiteralPath $source).Hash -eq (Get-FileHash -LiteralPath $target).Hash) {
        Write-Output 'Global instruction is already up to date.'
        return
    }
    if (-not $Replace) {
        throw "Global instruction differs. Compare '$target' with '$source' locally. Merge manually or rerun with -Replace to back up and replace it."
    }
}

if ($PSCmdlet.ShouldProcess($target, 'Install global Copilot instruction')) {
    if ($exists) {
        $backupDir = Join-Path $CopilotHome '.myskill-memory-backup'
        $backup = Join-Path $backupDir ("{0}.{1}.bak" -f $fileName, [guid]::NewGuid())
        New-Item -ItemType Directory -Path $backupDir -Force | Out-Null
        Copy-Item -LiteralPath $target -Destination $backup
        Write-Output "Backed up the previous instruction to '$backup'."
    }
    else {
        New-Item -ItemType Directory -Path $CopilotHome -Force | Out-Null
    }
    Copy-Item -LiteralPath $source -Destination $target -Force
    Write-Output "Installed '$target'."
}
