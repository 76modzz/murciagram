# Genera las variantes -mobile (400px) y -desktop (1000px) de cada foto de assets/raw
# y las guarda en assets/img. Requiere ImageMagick (comando "magick").
param(
  [string]$Raw = "assets/raw",
  [string]$Out = "assets/img"
)

if (-not (Get-Command magick -ErrorAction SilentlyContinue)) {
  Write-Error "No se encuentra 'magick'. Instala ImageMagick y reinicia VS Code."
  exit 1
}

New-Item -ItemType Directory -Force -Path $Out | Out-Null

$fotos = Get-ChildItem -Path $Raw -File | Where-Object { $_.Extension -match '^\.(jpe?g|png|webp)$' }

if (-not $fotos) {
  Write-Warning "No hay imágenes en $Raw"
  exit 0
}

foreach ($f in $fotos) {
  $nombre = $f.BaseName
  magick $f.FullName -auto-orient -resize 400x -strip -quality 78 "$Out/$nombre-mobile.jpg"
  magick $f.FullName -auto-orient -resize '1000x>' -strip -quality 82 "$Out/$nombre-desktop.jpg"
  Write-Host "OK: $nombre -> $nombre-mobile.jpg, $nombre-desktop.jpg"
}
