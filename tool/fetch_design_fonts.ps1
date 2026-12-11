$ErrorActionPreference = 'Stop'
$designRoot = Split-Path -Parent $PSScriptRoot
$designFontDirectory = Join-Path $designRoot 'assets/fonts'
New-Item -ItemType Directory -Force -Path $designFontDirectory | Out-Null
$designFonts = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'design_fonts.json') | ConvertFrom-Json
foreach ($designFont in $designFonts) {
  $designDestination = Join-Path $designFontDirectory $designFont.file
  if (-not (Test-Path -LiteralPath $designDestination) -or
      (Get-FileHash -LiteralPath $designDestination -Algorithm SHA256).Hash.ToLowerInvariant() -ne $designFont.sha256) {
    Invoke-WebRequest -Uri $designFont.url -OutFile $designDestination -UseBasicParsing
  }
  if ((Get-FileHash -LiteralPath $designDestination -Algorithm SHA256).Hash.ToLowerInvariant() -ne $designFont.sha256) {
    throw "Font checksum mismatch: $($designFont.file)"
  }
  Write-Output "Verified $($designFont.file)"
}
$designLicenses = @('outfit', 'barlowcondensed', 'lora')
foreach ($designLicense in $designLicenses) {
  Invoke-WebRequest -Uri "https://raw.githubusercontent.com/google/fonts/main/ofl/$designLicense/OFL.txt" `
    -OutFile (Join-Path $designFontDirectory "$designLicense-LICENSE.txt") -UseBasicParsing
}
Write-Output 'Original Figma fonts are ready. Rebuild Flutter to bundle them for offline use.'
