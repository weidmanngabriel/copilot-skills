#requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$OutputParent,

    [ValidatePattern('\A[A-Za-z0-9][A-Za-z0-9-]{0,47}\z')]
    [string]$Name = 'mockup',

    [ValidateSet('starter', 'table', 'dialog', 'dashboard')]
    [string]$Template = 'starter'
)

$ErrorActionPreference = 'Stop'
$parent = Get-Item -LiteralPath $OutputParent
if ($parent -isnot [System.IO.DirectoryInfo]) {
    throw 'OutputParent must be an existing filesystem directory.'
}

$root = Split-Path -Parent $PSScriptRoot
$templates = @{
    starter   = 'templates/prototype-boilerplate.html'
    table     = 'examples/html/filterable-table.html'
    dialog    = 'examples/html/form-dialog.html'
    dashboard = 'examples/html/dashboard.html'
}
$vendor = Join-Path $root 'templates/bootstrap'
$markup = [IO.File]::ReadAllText((Join-Path $root $templates[$Template])).Replace('../../templates/bootstrap/', 'bootstrap/')
foreach ($file in @('bootstrap.min.css', 'LICENSE')) {
    if (-not [IO.File]::Exists((Join-Path $vendor $file))) {
        throw "Missing local asset: $file"
    }
}

# A fresh GUID and directory creation without Force prevent shared output.
$destination = Join-Path $parent.FullName ($Name + '-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $destination -ErrorAction Stop | Out-Null
try {
    $index = Join-Path $destination 'index.html'
    $assets = Join-Path $destination 'bootstrap'
    New-Item -ItemType Directory -Path $assets -ErrorAction Stop | Out-Null
    $stream = [IO.File]::Open($index, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write)
    try {
        $bytes = [Text.Encoding]::UTF8.GetBytes($markup)
        $stream.Write($bytes, 0, $bytes.Length)
    } finally {
        $stream.Dispose()
    }
    foreach ($file in @('bootstrap.min.css', 'LICENSE')) {
        [IO.File]::Copy((Join-Path $vendor $file), (Join-Path $assets $file), $false)
    }
} catch {
    throw "Setup failed; partial files are isolated in ${destination}: $_"
}
Write-Output $index
