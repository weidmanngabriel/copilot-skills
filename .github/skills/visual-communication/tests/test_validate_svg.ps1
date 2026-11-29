#requires -Version 5.1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$validator = Join-Path $root 'scripts/copilot-validate-svg.ps1'
$examples = @(Get-ChildItem -LiteralPath (Join-Path $root 'examples') -Filter '*.svg' -Recurse -File)
$examples += Get-Item -LiteralPath (Join-Path $root 'templates/svg-boilerplate.svg')
foreach ($file in $examples) {
    $before = (Get-FileHash -LiteralPath $file.FullName).Hash
    $result = & $validator -Path $file.FullName
    if ($result -notlike 'PASS:*' -or (Get-FileHash -LiteralPath $file.FullName).Hash -ne $before) {
        throw "Validation failed or modified input: $($file.Name)"
    }
}

$temp = Join-Path ([IO.Path]::GetTempPath()) ('svg-test-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $temp | Out-Null
try {
    $path = Join-Path $temp 'test [file].svg'
    $valid = '<svg xmlns="http://www.w3.org/2000/svg" width="360" height="240px" viewBox="0 0 360 240"><title>Test</title><desc>Example</desc><rect width="10" height="10"/></svg>'
    [IO.File]::WriteAllText($path, $valid)
    if ((& $validator -Path $path) -notlike 'PASS:*') { throw 'Valid fixture failed.' }

    $invalid = @{
        malformed = '<svg>'
        namespace = $valid.Replace('http://www.w3.org/2000/svg', 'urn:other')
        dimension = $valid.Replace('width="360"', 'width="0"')
        missingWidth = $valid.Replace('width="360"', '')
        viewBox = $valid.Replace('0 0 360 240', '0 0 -360 240')
        viewBoxCount = $valid.Replace('0 0 360 240', '0 0 360')
        title = $valid.Replace('<title>Test</title>', '<title/>')
        description = $valid.Replace('<desc>Example</desc>', '')
        dtd = '<!DOCTYPE svg [<!ENTITY example "text">]>' + $valid
        script = $valid.Replace('</svg>', '<script/></svg>')
        foreignObject = $valid.Replace('</svg>', '<foreignObject/></svg>')
        event = $valid.Replace('<rect ', '<rect onclick="test()" ')
        href = $valid.Replace('</svg>', '<use href="other.svg#shape"/></svg>')
    }
    foreach ($case in $invalid.Keys) {
        [IO.File]::WriteAllText($path, $invalid[$case])
        $rejected = $false
        try { & $validator -Path $path | Out-Null }
        catch { $rejected = $true }
        if (-not $rejected) { throw "Invalid fixture accepted: $case" }
    }
    Write-Output "PASS: $($examples.Count) examples/template, valid fixture and $($invalid.Count) rejection cases."
} finally {
    Remove-Item -LiteralPath $temp -Recurse -Force
}
