#requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Path
)

$ErrorActionPreference = 'Stop'
$file = Get-Item -LiteralPath $Path
if ($file -isnot [IO.FileInfo] -or $file.Extension -ne '.svg') {
    throw 'Expected one local .svg file.'
}

# Parse only the supplied file; never resolve DTDs or external entities.
$settings = New-Object System.Xml.XmlReaderSettings
$settings.DtdProcessing = [System.Xml.DtdProcessing]::Prohibit
$settings.XmlResolver = $null
$settings.MaxCharactersInDocument = 5000000
$xml = New-Object System.Xml.XmlDocument
$xml.XmlResolver = $null
$stream = [IO.File]::OpenRead($file.FullName)
try {
    $reader = [Xml.XmlReader]::Create($stream, $settings)
    try { $xml.Load($reader) }
    finally { $reader.Dispose() }
} finally { $stream.Dispose() }

$root = $xml.DocumentElement
$ns = 'http://www.w3.org/2000/svg'
if ($null -eq $root -or $root.LocalName -cne 'svg' -or $root.NamespaceURI -cne $ns) {
    throw 'Missing SVG root or namespace.'
}

function Read-Number([string]$Value) {
    $number = 0.0
    if ($Value -notmatch '\A[+-]?(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)(?:[eE][+-]?[0-9]+)?\z' -or
        -not [double]::TryParse($Value, [Globalization.NumberStyles]::Float, [Globalization.CultureInfo]::InvariantCulture, [ref]$number) -or
        [double]::IsInfinity($number) -or [double]::IsNaN($number)) {
        throw 'Expected a finite SVG number.'
    }
    return $number
}

$width = $root.GetAttribute('width')
$height = $root.GetAttribute('height')
foreach ($dimension in @($width, $height)) {
    if ((Read-Number ($dimension -creplace 'px\z', '')) -le 0) {
        throw 'Width and height must be positive pixel dimensions.'
    }
}

$viewBox = $root.GetAttribute('viewBox').Trim()
$parts = @($viewBox -split '(?:\s*,\s*|\s+)')
if ($parts.Count -ne 4) { throw 'viewBox must contain four numbers.' }
$numbers = @($parts | ForEach-Object { Read-Number $_ })
if ($numbers[2] -le 0 -or $numbers[3] -le 0) {
    throw 'viewBox width and height must be positive.'
}

$namespaces = New-Object System.Xml.XmlNamespaceManager($xml.NameTable)
$namespaces.AddNamespace('svg', $ns)
foreach ($tag in @('title', 'desc')) {
    $node = $root.SelectSingleNode("svg:$tag", $namespaces)
    if ($null -eq $node -or [string]::IsNullOrWhiteSpace($node.InnerText)) {
        throw "Missing or empty SVG $tag."
    }
}

# Basic passive-SVG checks, not a sanitizer or complete security audit.
foreach ($element in $xml.SelectNodes('//*')) {
    if ($element.LocalName -in @('script', 'foreignObject')) {
        throw "Unexpected active SVG element: $($element.LocalName)."
    }
    foreach ($attribute in $element.Attributes) {
        if ($attribute.LocalName -match '^on') { throw 'Unexpected event handler.' }
        if ($attribute.LocalName -eq 'href' -and $attribute.Value -notmatch '\A#[^\s]+\z') {
            throw 'Only same-document fragment href references are allowed.'
        }
    }
}

Write-Output "PASS: $($file.Name) | $width x $height | viewBox=$viewBox | title/desc present"
