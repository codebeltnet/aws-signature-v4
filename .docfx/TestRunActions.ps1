#requires -Version 7.3
# Reuse the reviewed, repository-independent archive and run-action checks from the reference.
[CmdletBinding()]
param(
    [string] $DocfxRoot = $PSScriptRoot,
    [string] $OciArchivePath,
    [switch] $CheckDeterminism
)
$ErrorActionPreference = 'Stop'
$validator = 'https://raw.githubusercontent.com/codebeltnet/xunit/507b950d45d98a35f37e485d0d46d8b5a7f74543/.docfx/TestRunActions.ps1'
$work = [IO.Directory]::CreateTempSubdirectory('awssignature4-validator-').FullName
try {
    $scriptPath = Join-Path $work 'TestRunActions.ps1'
    Invoke-WebRequest $validator -OutFile $scriptPath -TimeoutSec 30
    if ((Get-FileHash $scriptPath -Algorithm SHA256).Hash -ne '321ED0526D44FE2887DFE59763FBA63839B4AEFFBBE79C70A54F7E54C698B009') {
        throw 'Unexpected DocFX validator checksum.'
    }
    & $scriptPath -DocfxRoot $DocfxRoot -CheckDeterminism:$CheckDeterminism -OciArchivePath $OciArchivePath -RequireFrameworkViews
}
finally {
    Remove-Item -LiteralPath $work -Recurse -Force
}
