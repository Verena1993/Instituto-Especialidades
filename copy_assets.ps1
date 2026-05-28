# Script para copiar las imágenes generadas a la carpeta de imágenes del proyecto
$brainDir = "C:\Users\USER\.gemini\antigravity\brain\8c01122f-6aba-46b1-8473-c2ee863bbe2b"
$projectDir = "C:\Users\USER\.gemini\antigravity\scratch\instituto-martino-especialidades"
$imagesDir = "$projectDir\images"

# Asegurar que el directorio de imágenes existe
if (!(Test-Path $imagesDir)) {
    New-Item -ItemType Directory -Path $imagesDir -Force | Out-Null
}

# Mapa de archivos de origen a destino
$images = @{
    "clinic_hero_bg_1779987419968.png" = "clinic_hero_bg.png"
    "cataratas_1779987449005.png"      = "cataratas.png"
    "retina_1779987466892.png"         = "retina.png"
    "glaucoma_1779987484827.png"       = "glaucoma.png"
    "oftalmologia_infantil_1779987501355.png" = "oftalmologia_infantil.png"
    "ojo_seco_1779987569545.png"       = "ojo_seco.png"
}

Write-Output "Copiando imágenes clínicas premium al proyecto..."
foreach ($src in $images.Keys) {
    $srcPath = Join-Path $brainDir $src
    $destPath = Join-Path $imagesDir $images[$src]
    if (Test-Path $srcPath) {
        Copy-Item -Path $srcPath -Destination $destPath -Force
        Write-Output "Copiado exitoso: $src -> $($images[$src])"
    } else {
        Write-Warning "No se encontró el archivo de origen: $srcPath"
    }
}
Write-Output "Proceso de copiado finalizado correctamente."
