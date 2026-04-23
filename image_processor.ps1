# Скрипт для массового переименования и изменения размера изображений
# Требуется ImageMagick: https://imagemagick.org

Write-Host "Starting media automation..." -ForegroundColor Cyan

# 1. Пакетное переименование (Pattern: logo + number)
Get-ChildItem -Filter *.* | ForEach-Object { 
    if ($_.Name -match '(\d+)') { 
        $num = $matches[1]; 
        Rename-Item $_ -NewName ("logo" + $num + ".png") 
    } 
}

# 2. Изменение размера до 200x200 с белой подложкой
Get-ChildItem -Filter '*.png' | ForEach-Object { 
    magick $_.FullName -resize 200x200 -background white -gravity center -extent 200x200 "$($_.FullName)" 
}

Write-Host "Success! All files processed." -ForegroundColor Green
