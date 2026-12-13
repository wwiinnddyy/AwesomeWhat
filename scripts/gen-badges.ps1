# Generates the SVG badges under assets/langs and assets/platforms.
# Usage: pwsh scripts/gen-badges.ps1
# To add a new language/platform, append it to the lists below and re-run.

$root = Split-Path -Parent $PSScriptRoot

# file name => (label, background color)
$langs = [ordered]@{
  'c'          = @('C',          '#555555')
  'cpp'        = @('C++',        '#F34B7D')
  'csharp'     = @('C#',         '#178600')
  'java'       = @('Java',       '#B07219')
  'kotlin'     = @('Kotlin',     '#A97BFF')
  'swift'      = @('Swift',      '#F05138')
  'rust'       = @('Rust',       '#DEA584')
  'python'     = @('Python',     '#3572A5')
  'javascript' = @('JavaScript', '#F1E05A')
  'typescript' = @('TypeScript', '#3178C6')
  'go'         = @('Go',         '#00ADD8')
  'shell'      = @('Shell',      '#89E051')
}

$platforms = [ordered]@{
  'windows'        = @('Windows',        '#0078D4')
  'linux'          = @('Linux',          '#E9A100')
  'macos'          = @('macOS',          '#3A3A3C')
  'android'        = @('Android',        '#3DDC84')
  'ios'            = @('iOS',            '#007AFF')
  'web'            = @('Web',            '#E34F26')
  'cross-platform' = @('Cross-platform', '#6B7280')
}

function New-Badge($dir, $file, $label, $bg, $prefix) {
  $text = if ($prefix) { "$prefix $label" } else { $label }
  $w = [int][Math]::Ceiling($text.Length * 6.3 + 16)
  $r = [Convert]::ToInt32($bg.Substring(1,2),16)
  $g = [Convert]::ToInt32($bg.Substring(3,2),16)
  $b = [Convert]::ToInt32($bg.Substring(5,2),16)
  $lum = (0.299*$r + 0.587*$g + 0.114*$b)
  $fg = if ($lum -gt 150) { '#1F2328' } else { '#FFFFFF' }
  $cx = $w / 2
  $svg = @"
<svg xmlns="http://www.w3.org/2000/svg" width="$w" height="20" viewBox="0 0 $w 20" role="img" aria-label="$label">
  <rect x="0.5" y="0.5" width="$($w - 1)" height="19" rx="4" fill="$bg" stroke="#000000" stroke-opacity="0.12"/>
  <text x="$cx" y="13.5" fill="$fg" font-family="-apple-system,BlinkMacSystemFont,'Segoe UI',Helvetica,Arial,sans-serif" font-size="11" font-weight="600" text-anchor="middle">$text</text>
</svg>
"@
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  Set-Content -Path (Join-Path $dir "$file.svg") -Value $svg -Encoding UTF8
}

foreach ($k in $langs.Keys)     { New-Badge (Join-Path $root 'assets\langs')     $k $langs[$k][0]     $langs[$k][1]     $null }
foreach ($k in $platforms.Keys) { New-Badge (Join-Path $root 'assets\platforms') $k $platforms[$k][0] $platforms[$k][1] $null }
Write-Host "Generated $($langs.Count) language and $($platforms.Count) platform badges."
