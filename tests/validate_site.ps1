$root = Split-Path -Parent $PSScriptRoot
$required = 'index.html', 'style.css', 'script.js', 'README.md', '.nojekyll'
$errors = @()

foreach ($file in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $file))) {
        $errors += "File tidak ditemukan: $file"
    }
}

$indexPath = Join-Path $root 'index.html'
if (Test-Path -LiteralPath $indexPath) {
    $html = Get-Content -Raw -LiteralPath $indexPath

    foreach ($text in @(
        'Hamiz Rabbani',
        '103032300133',
        'IT-47-03',
        'github.com/Hamijeu',
        'linkedin.com/in/hamiz-rabbani-49b8411b7',
        'hamizrab@gmail.com'
    )) {
        if (-not $html.Contains($text)) {
            $errors += "Konten tidak ditemukan: $text"
        }
    }

    if ($html.Contains('6285156913412')) {
        $errors += 'Nomor WhatsApp tidak boleh dipublikasikan'
    }

    foreach ($id in 'home', 'about', 'skills', 'projects', 'cloud', 'contact') {
        if (-not $html.Contains("id=`"$id`"")) {
            $errors += "Section tidak ditemukan: $id"
        }
    }

    [regex]::Matches($html, 'src="(assets/screenshots/[^"]+)"') | ForEach-Object {
        $asset = $_.Groups[1].Value.Replace('/', [IO.Path]::DirectorySeparatorChar)
        if (-not (Test-Path -LiteralPath (Join-Path $root $asset))) {
            $errors += "Aset tidak ditemukan: $($_.Groups[1].Value)"
        }
    }
}

$allText = Get-ChildItem -LiteralPath $root -File |
    Where-Object { $_.Extension -in '.html', '.css', '.js', '.md' } |
    ForEach-Object { Get-Content -Raw -LiteralPath $_.FullName }

if (($allText -join "`n").Contains('6285156913412')) {
    $errors += 'Nomor WhatsApp ditemukan pada file situs'
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host 'VALID: seluruh pemeriksaan situs lulus.'
