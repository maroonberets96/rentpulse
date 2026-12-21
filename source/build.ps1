# Builds "RentPulse.html" from arrears-report.src.html by embedding logos,
# so staff get a single file that works offline. No tenant data goes into the file:
# the Period Movement CSV is read in the browser each time.
# Logos: place brand_logo_dark.png and brand_logo_white.png in source\branding (or pass -BrandDir).
# If no logo files are present, clean placeholder SVG wordmarks are embedded automatically.
# To run: right-click > Run with PowerShell.
param(
    [string]$BrandDir = (Join-Path (Split-Path -Parent $MyInvocation.MyCommand.Path) 'branding')
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

function Get-LogoDataUri([string]$filePath, [string]$fillHex) {
    if (Test-Path -LiteralPath $filePath) {
        $b64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($filePath))
        return "data:image/png;base64,$b64"
    }
    $svg = "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 180 36'><rect x='0' y='4' width='28' height='28' rx='7' fill='#c9621f'/><path d='M7 22l5-6 4 4 5-7' fill='none' stroke='#ffffff' stroke-width='2.4' stroke-linecap='round' stroke-linejoin='round'/><text x='38' y='24' font-family='Arial,Helvetica,sans-serif' font-size='18' font-weight='700' fill='$fillHex'>RentPulse</text></svg>"
    $b64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($svg))
    return "data:image/svg+xml;base64,$b64"
}

$logoDark  = Get-LogoDataUri (Join-Path $BrandDir 'brand_logo_dark.png')  '#1d1d1f'
$logoWhite = Get-LogoDataUri (Join-Path $BrandDir 'brand_logo_white.png') '#f5f5f7'

$src = [IO.File]::ReadAllText((Join-Path $here 'arrears-report.src.html'))
$out = $src.Replace('LOGO_WHITE_DATA_URI', $logoWhite).Replace('LOGO_DATA_URI', $logoDark)
[IO.File]::WriteAllText((Join-Path $here '..\RentPulse.html'), $out, (New-Object Text.UTF8Encoding $false))
Write-Host 'Built RentPulse.html'
