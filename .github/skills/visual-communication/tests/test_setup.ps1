#requires -Version 5.1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$script = Join-Path $root 'scripts/new-prototype.ps1'
$vendor = Join-Path $root 'templates/bootstrap'
$temp = Join-Path ([IO.Path]::GetTempPath()) ('prototype-test-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $temp | Out-Null
$jobs = @()
try {
    $kinds = @('starter', 'table', 'dialog', 'dashboard', 'starter', 'starter')
    foreach ($kind in $kinds) {
        $jobs += Start-Job -ScriptBlock {
            param($path, $parent, $kind)
            $ErrorActionPreference = 'Stop'
            & $path -OutputParent $parent -Name review -Template $kind
        } -ArgumentList $script, $temp, $kind
    }
    $jobs | Wait-Job -Timeout 120 | Out-Null
    $paths = @()
    foreach ($job in $jobs) {
        if ($job.State -ne 'Completed') { throw "Setup job failed: $($job.State)" }
        $paths += @(Receive-Job -Job $job -ErrorAction Stop)
    }
    if ($paths.Count -ne 6 -or @($paths | Sort-Object -Unique).Count -ne 6) {
        throw 'Parallel setup did not return six unique paths.'
    }
    foreach ($path in $paths) {
        $folder = Split-Path -Parent $path
        if ((Split-Path -Parent $folder) -ne $temp) { throw 'Output escaped test directory.' }
        if (-not [IO.File]::ReadAllText($path).Contains('href="bootstrap/bootstrap.min.css"')) {
            throw 'Missing local stylesheet link.'
        }
        foreach ($file in @('bootstrap.min.css', 'LICENSE')) {
            $expected = (Get-FileHash -LiteralPath (Join-Path $vendor $file)).Hash
            $actual = (Get-FileHash -LiteralPath (Join-Path (Join-Path $folder 'bootstrap') $file)).Hash
            if ($actual -ne $expected) { throw "Asset changed: $file" }
        }
    }
    $before = (Get-FileHash -LiteralPath $paths[0]).Hash
    $next = & $script -OutputParent $temp -Name review
    if ($next -in $paths -or (Get-FileHash -LiteralPath $paths[0]).Hash -ne $before) {
        throw 'Existing prototype was reused or modified.'
    }
    $rejected = $false
    try { & $script -OutputParent $temp -Name '../escape' | Out-Null }
    catch { $rejected = $true }
    if (-not $rejected) { throw 'Invalid name was accepted.' }
    Write-Output 'PASS: parallel setup, template choices, local assets, non-overwrite and invalid name.'
} finally {
    if ($jobs.Count) { $jobs | Remove-Job -Force }
    Remove-Item -LiteralPath $temp -Recurse -Force
}
