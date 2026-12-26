param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Title,

    [Parameter(Position = 1)]
    [string]$Slug = ""
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($Slug)) {
    # Cyrillic lowercase letters -> latin (char codes keep this file ASCII-only,
    # so Windows PowerShell 5.1 reads it correctly regardless of encoding).
    $pairs = @(
        @(0x0430, "a"),  @(0x0431, "b"),  @(0x0432, "v"),  @(0x0433, "g"),  @(0x0434, "d"),
        @(0x0435, "e"),  @(0x0451, "e"),  @(0x0436, "zh"), @(0x0437, "z"),  @(0x0438, "i"),
        @(0x0439, "y"),  @(0x043A, "k"),  @(0x043B, "l"),  @(0x043C, "m"),  @(0x043D, "n"),
        @(0x043E, "o"),  @(0x043F, "p"),  @(0x0440, "r"),  @(0x0441, "s"),  @(0x0442, "t"),
        @(0x0443, "u"),  @(0x0444, "f"),  @(0x0445, "h"),  @(0x0446, "ts"), @(0x0447, "ch"),
        @(0x0448, "sh"), @(0x0449, "sch"), @(0x044A, ""),  @(0x044B, "y"),  @(0x044C, ""),
        @(0x044D, "e"),  @(0x044E, "yu"), @(0x044F, "ya")
    )
    $map = @{}
    foreach ($pair in $pairs) {
        $map[[char]$pair[0]] = [string]$pair[1]
    }

    $sb = New-Object System.Text.StringBuilder
    foreach ($ch in $Title.ToLowerInvariant().ToCharArray()) {
        if ($map.ContainsKey($ch)) {
            [void]$sb.Append($map[$ch])
        } elseif ("$ch" -match "[a-z0-9]") {
            [void]$sb.Append($ch)
        } else {
            [void]$sb.Append("-")
        }
    }
    $Slug = ($sb.ToString() -replace "-+", "-").Trim("-")
}

if ([string]::IsNullOrWhiteSpace($Slug)) {
    $Slug = "post"
}

$date = Get-Date -Format "yyyy-MM-dd"
$dir = Join-Path $PSScriptRoot "_posts"
$path = Join-Path $dir "$date-$Slug.md"

if (Test-Path $path) {
    Write-Error "File already exists: $path"
}

New-Item -ItemType Directory -Force -Path $dir | Out-Null

$templatePath = Join-Path $PSScriptRoot "_templates\post.md"
$utf8 = New-Object System.Text.UTF8Encoding($false)
$template = [System.IO.File]::ReadAllText($templatePath, $utf8).TrimStart([char]0xFEFF)

$escapedTitle = $Title.Replace('"', '\"')
$content = $template.Replace("{{TITLE}}", $escapedTitle).Replace("{{DATE}}", $date)

[System.IO.File]::WriteAllText($path, $content, $utf8)
Write-Host "Created: $path"
