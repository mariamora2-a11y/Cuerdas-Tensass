# Build script for cuaderno_cuerdas_tensas.html
# Assembles parts into single file
$parts = @()
$dir = "c:\Users\braya\OneDrive\Documentos\cuerdas tensas"
for ($i = 1; $i -le 6; $i++) {
    $f = Join-Path $dir "part$i.html"
    if (Test-Path $f) { $parts += Get-Content $f -Raw -Encoding UTF8 }
}
$out = $parts -join "`n"
$outFile = Join-Path $dir "cuaderno_cuerdas_tensas.html"
[System.IO.File]::WriteAllText($outFile, $out, [System.Text.Encoding]::UTF8)
Write-Host "Built cuaderno_cuerdas_tensas.html ($($out.Length) chars)"
